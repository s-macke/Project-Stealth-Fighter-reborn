"""Capture per-tick SID register writes by executing the original ms music driver."""
import json
from pathlib import Path

from disasm6502 import MODE_SIZE, OPCODES


class MusicCPU:
    """Instruction-level interpreter for the opcodes used by the two ms scores."""

    def __init__(self, program):
        self.mem = bytearray(65536)
        self.mem[0x800:0x800 + len(program)] = program
        self.a = self.x = self.y = self.p = 0
        self.sp = 255
        self.writes = []

    def nz(self, value):
        value &= 255
        self.p = (self.p & ~0x82) | (value & 128) | (2 if value == 0 else 0)
        return value

    def push(self, value):
        self.mem[256 + self.sp] = value & 255
        self.sp = (self.sp - 1) & 255

    def pop(self):
        self.sp = (self.sp + 1) & 255
        return self.mem[256 + self.sp]

    def call(self, pc):
        m = self.mem
        self.push(255)
        self.push(254)  # outer RTS returns to $FFFF
        for _ in range(10000):
            if pc == 65535:
                return
            op, mode = OPCODES[m[pc]]
            arg = m[pc + 1]
            word = arg | m[pc + 2] << 8
            addr = arg
            if mode in ('abs', 'ind'):
                addr = word
            elif mode == 'abx':
                addr = (word + self.x) & 65535
            elif mode == 'aby':
                addr = (word + self.y) & 65535
            elif mode == 'izy':
                addr = ((m[arg] | m[(arg + 1) & 255] << 8) + self.y) & 65535
            elif mode not in ('acc', 'imm', 'imp', 'zp', 'rel'):
                raise ValueError(f'Unsupported score addressing mode {mode} at ${pc:04X}')
            v = arg if mode == 'imm' else m[addr]
            pc += MODE_SIZE[mode]
            if op in ('LDA', 'LDX', 'LDY'):
                setattr(self, op[-1].lower(), self.nz(v))
            elif op in ('STA', 'STX', 'STY'):
                m[addr] = getattr(self, op[-1].lower())
                if 0xD400 <= addr <= 0xD418:
                    self.writes.extend((addr - 0xD400, m[addr]))
            elif op in ('TAX', 'TAY', 'TXA', 'TYA'):
                setattr(self, op[2].lower(), self.nz(getattr(self, op[1].lower())))
            elif op in ('INX', 'INY', 'DEX', 'DEY'):
                reg = op[-1].lower()
                setattr(self, reg, self.nz(getattr(self, reg) + (1 if op.startswith('IN') else -1)))
            elif op in ('CMP', 'CPY'):
                reg = self.a if op == 'CMP' else self.y
                self.p = (self.p & ~1) | int(reg >= v)
                self.nz(reg - v)
            elif op in ('ADC', 'SBC'):
                operand = v if op == 'ADC' else v ^ 255
                result = self.a + operand + (self.p & 1)
                overflow = (~(self.a ^ operand) & (self.a ^ result) & 128) >> 1
                self.p = (self.p & ~65) | overflow | int(result > 255)
                self.a = self.nz(result)
            elif op == 'ASL' and mode == 'acc':
                self.p = (self.p & ~1) | (self.a >> 7)
                self.a = self.nz(self.a << 1)
            elif op == 'AND':
                self.a = self.nz(self.a & v)
            elif op == 'ORA':
                self.a = self.nz(self.a | v)
            elif op in ('SEC', 'CLC'):
                self.p = (self.p & ~1) | int(op == 'SEC')
            elif mode == 'rel':
                flag = {'BEQ': 2, 'BNE': 2, 'BCC': 1, 'BCS': 1, 'BPL': 128, 'BMI': 128}[op]
                if bool(self.p & flag) == (op in ('BEQ', 'BCS', 'BMI')):
                    pc += arg if arg < 128 else arg - 256
            elif op == 'JSR':
                self.push((pc - 1) >> 8)
                self.push(pc - 1)
                pc = word
            elif op == 'RTS':
                pc = ((self.pop() | self.pop() << 8) + 1) & 65535
            elif op == 'JMP':
                pc = word if mode == 'abs' else m[word] | m[(word & 0xFF00) | ((word + 1) & 255)] << 8
            elif op in ('PHA', 'PHP'):
                self.push(self.a if op == 'PHA' else self.p | 48)
            elif op == 'PLA':
                self.a = self.nz(self.pop())
            elif op == 'PLP':
                self.p = self.pop()
            elif op != 'NOP':
                raise ValueError(f'Unsupported score opcode {op} at ${pc - MODE_SIZE[mode]:04X}')
        raise ValueError('Music driver failed to return')


def capture(program, title):
    """Run ms continuously across the no-input jet-band sequence in tt."""
    cpu = MusicCPU(program)
    cpu.call(0x0800)
    frames = []
    pos = 0x247A - 0x2000
    transition = None

    def tick():
        cpu.call(0x0803)
        frames.append(cpu.writes)
        cpu.writes = []

    while pos + 1 < len(title):
        count, period = title[pos:pos + 2]
        pos += 2
        if count:
            for _ in range(count * period):
                tick()
        elif period == 1:
            cpu.call(0x0806)
        elif period == 0x80:
            tick()  # tt sets $EB negative before the wait counter starts
            for _ in range((title[0x2159 - 0x2000] << 8) - 1):
                tick()
            transition = len(frames)
            cpu.call(0x0809)
        elif period == 3 and transition is not None:
            return dict(hz=50, transition=transition, frames=frames)
        else:
            raise ValueError(f'Unexpected title command at ${0x2000 + pos - 2:04X}')
    raise ValueError('Missing end of title sequence')


def capture_boot_chime(program, n_frames=85):
    """Capture the 3rd `ms` audio cue (`$080C`, ~77 PAL frames classified teletype/page-scroll chime)."""
    cpu = MusicCPU(program)
    cpu.call(0x0800)
    cpu.call(0x080C)
    sub_frames = []
    for _ in range(n_frames):
        cpu.call(0x0803)
        sub_frames.append(cpu.writes)
        cpu.writes = []
    return sub_frames


def capture_song_b(program, n_frames=298):
    """Capture standalone `Song B` (`$0809`: jet fly-off + 3-note closing fanfare), including
    the SID register state initialized by `$0806` so it plays cleanly standalone."""
    cpu = MusicCPU(program)
    cpu.call(0x0800)
    cpu.call(0x0806)
    cpu.call(0x0803)
    # Collapse initial SID state (master volume 119 + voice ADSR/control) into a compact prelude
    sid_state = {}
    for j in range(0, len(cpu.writes), 2):
        sid_state[cpu.writes[j]] = cpu.writes[j + 1]
    prelude = []
    for reg, val in sorted(sid_state.items()):
        prelude.extend((reg, val))
    cpu.writes = []
    cpu.call(0x0809)
    sub_frames = []
    for i in range(n_frames):
        cpu.call(0x0803)
        sub_frames.append(prelude + cpu.writes if i == 0 else cpu.writes)
        cpu.writes = []
    return sub_frames


def export_music(directory: Path, destination: Path):
    ms_raw = (directory / 'ms').read_bytes()[2:]
    tt_raw = (directory / 'tt').read_bytes()[2:]
    score = capture(ms_raw, tt_raw)
    score['boot_chime'] = capture_boot_chime(ms_raw)
    score['song_b'] = capture_song_b(ms_raw)
    destination.write_text(json.dumps(score, separators=(',', ':')), encoding='utf-8')
