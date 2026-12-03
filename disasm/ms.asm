; Module: ms (SID music player & soundtrack)
; File:   data/extract/ms (1629 bytes, PRG header=$0800)
; Base:   $0800-$0E5B (1627 bytes)
; Symbols: disasm/symbols/title.json
; Mode:   flow-based recursive descent (group: ms, tt, d3)
; Stats:  489 instructions, 970 B code (59.6%), 657 B data/unreached
; Notice: indirect JMP(s) at $0958

SID_INIT:
  $0800: 4C 0F 08  JMP L_080F            
SID_PLAY:
  $0803: 4C 37 08  JMP L_0837            
SID_PLAY_SONG_A:
  $0806: 4C 41 0B  JMP L_0B41            
SID_PLAY_SONG_B:
  $0809: 4C 7D 0B  JMP L_0B7D            
SID_SILENCE:
  $080C: 4C CA 0B  JMP L_0BCA            
L_080F:
  $080F: A0 3E     LDY #$3E               ; '>'
  $0811: A9 00     LDA #$00              
L_0813:
  $0813: 88        DEY                   
  $0814: 99 1C 0E  STA D_0E1C,Y          
  $0817: C0 18     CPY #$18              
  $0819: D0 F8     BNE L_0813            
L_081B:
  $081B: 99 1C 0E  STA D_0E1C,Y          
  $081E: 99 00 D4  STA SID_V1_FREQLO,Y   
  $0821: 88        DEY                   
  $0822: 10 F7     BPL L_081B            
  $0824: 8C 27 0E  STY D_0E27            
  $0827: 8C 3A 0E  STY D_0E3A            
  $082A: 8C 4D 0E  STY D_0E4D            
  $082D: 8C 28 0E  STY D_0E28            
  $0830: 8C 3B 0E  STY D_0E3B            
  $0833: 8C 4E 0E  STY D_0E4E            
  $0836: 60        RTS                   
L_0837:
  $0837: EA        NOP                   
  $0838: 20 58 08  JSR L_0858            
  $083B: 20 7F 0A  JSR L_0A7F            
  $083E: 20 66 08  JSR L_0866            
  $0841: 20 7F 0A  JSR L_0A7F            
  $0844: 20 74 08  JSR L_0874            
  $0847: 20 7F 0A  JSR L_0A7F            
  $084A: A9 55     LDA #$55               ; 'U'
  $084C: 85 48     STA $48               
  $084E: A9 0E     LDA #$0E              
  $0850: 85 49     STA $49               
  $0852: 60        RTS                   
L_0853:
  $0853: A9 60     LDA #$60               ; '`'
  $0855: 8D 37 08  STA L_0837            
L_0858:
  $0858: A9 1C     LDA #$1C              
  $085A: A2 0E     LDX #$0E              
  $085C: A0 00     LDY #$00              
  $085E: 4C 7A 08  JMP L_087A            
L_0861:
  $0861: A9 60     LDA #$60               ; '`'
  $0863: 8D 37 08  STA L_0837            
L_0866:
  $0866: A9 2F     LDA #$2F               ; '/'
  $0868: A2 0E     LDX #$0E              
  $086A: A0 07     LDY #$07              
  $086C: 4C 7A 08  JMP L_087A            
L_086F:
  $086F: A9 60     LDA #$60               ; '`'
  $0871: 8D 37 08  STA L_0837            
L_0874:
  $0874: A9 42     LDA #$42               ; 'B'
  $0876: A2 0E     LDX #$0E              
  $0878: A0 0E     LDY #$0E              
L_087A:
  $087A: 85 48     STA $48               
  $087C: 86 49     STX $49               
  $087E: 84 4A     STY $4A               
  $0880: A0 D4     LDY #$D4              
  $0882: 84 4B     STY $4B               
L_0884:
  $0884: A0 11     LDY #$11              
  $0886: B1 48     LDA ($48),Y           
  $0888: 85 4C     STA $4C               
  $088A: C8        INY                   
  $088B: B1 48     LDA ($48),Y           
  $088D: 85 4D     STA $4D               
  $088F: 60        RTS                   
SID_DUP_VOICE_ADSR:
  $0890: A0 05     LDY #$05              
  $0892: B1 48     LDA ($48),Y           
  $0894: 20 AD 08  JSR L_08AD            
  $0897: 91 48     STA ($48),Y           
  $0899: A0 07     LDY #$07              
  $089B: B1 48     LDA ($48),Y           
  $089D: 20 AD 08  JSR L_08AD            
  $08A0: 91 48     STA ($48),Y           
  $08A2: 60        RTS                   
SID_DUP_GLOBAL_VOL:
  $08A3: AD 58 0E  LDA D_0E58            
  $08A6: 20 AD 08  JSR L_08AD            
  $08A9: 8D 58 0E  STA D_0E58            
  $08AC: 60        RTS                   
L_08AD:
  $08AD: 29 0F     AND #$0F              
  $08AF: 85 4E     STA $4E               
  $08B1: 0A        ASL A                 
  $08B2: 0A        ASL A                 
  $08B3: 0A        ASL A                 
  $08B4: 0A        ASL A                 
  $08B5: 05 4E     ORA $4E               
  $08B7: 60        RTS                   
L_08B8:
  $08B8: A9 80     LDA #$80              
  $08BA: A0 02     LDY #$02              
  $08BC: 20 B2 0A  JSR L_0AB2            
  $08BF: C8        INY                   
  $08C0: A9 01     LDA #$01              
  $08C2: 4C B2 0A  JMP L_0AB2            
L_08C5:
  $08C5: A0 12     LDY #$12              
  $08C7: 4C D9 08  JMP L_08D9            
  $08CA:  .byte $A0, $12, $4C, $D5, $08                ; |..L..|
L_08CF:
  $08CF: A0 12     LDY #$12              
  $08D1: 91 48     STA ($48),Y           
  $08D3: 68        PLA                   
  $08D4: 88        DEY                   
  $08D5: 91 48     STA ($48),Y           
  $08D7: 68        PLA                   
  $08D8: 88        DEY                   
L_08D9:
  $08D9: 91 48     STA ($48),Y           
  $08DB: 68        PLA                   
  $08DC: 88        DEY                   
  $08DD: 91 48     STA ($48),Y           
  $08DF: A0 77     LDY #$77               ; 'w'
  $08E1: 4C EE 08  JMP L_08EE            
  $08E4:  .byte $A0, $12, $91, $48, $68, $88, $91, $48 ; |...Hh..H|
  $08EC:  .byte $A0, $7F                               ; |..|
L_08EE:
  $08EE: 8C 18 D4  STY SID_MODVOL        
  $08F1: 8C 57 0E  STY D_0E57            
  $08F4: A2 F0     LDX #$F0              
  $08F6: 8E 17 D4  STX SID_RESFILT       
  $08F9: 20 72 0A  JSR L_0A72            
  $08FC: 20 84 08  JSR L_0884            
  $08FF: A0 12     LDY #$12              
  $0901: B1 48     LDA ($48),Y           
  $0903: 48        PHA                   
  $0904: 88        DEY                   
  $0905: B1 48     LDA ($48),Y           
  $0907: A0 0D     LDY #$0D              
  $0909: 91 48     STA ($48),Y           
  $090B: C8        INY                   
  $090C: 68        PLA                   
  $090D: 91 48     STA ($48),Y           
  $090F: A0 0C     LDY #$0C              
  $0911: A9 FF     LDA #$FF              
  $0913: 91 48     STA ($48),Y           
L_0915:
  $0915: A0 0A     LDY #$0A              
  $0917: B1 48     LDA ($48),Y           
  $0919: 88        DEY                   
  $091A: 91 48     STA ($48),Y           
  $091C: 20 B8 08  JSR L_08B8            
  $091F: A0 00     LDY #$00              
  $0921: B1 4C     LDA ($4C),Y           
  $0923: D0 36     BNE L_095B            
  $0925: A0 0B     LDY #$0B              
  $0927: A9 FF     LDA #$FF              
  $0929: 91 48     STA ($48),Y           
  $092B: A0 10     LDY #$10              
  $092D: 91 48     STA ($48),Y           
  $092F: A0 06     LDY #$06              
  $0931: A9 00     LDA #$00              
  $0933: 91 4A     STA ($4A),Y           
  $0935: 20 AC 0A  JSR L_0AAC            
  $0938: 4C D9 09  JMP L_09D9            
L_093B:
  $093B: 91 48     STA ($48),Y           
  $093D: C8        INY                   
  $093E: 91 48     STA ($48),Y           
  $0940: 60        RTS                   
L_0941:
  $0941: A0 0F     LDY #$0F              
  $0943: B1 48     LDA ($48),Y           
  $0945: 85 4C     STA $4C               
  $0947: C8        INY                   
  $0948: B1 48     LDA ($48),Y           
  $094A: 85 4D     STA $4D               
  $094C: A2 13     LDX #$13              
  $094E: A0 13     LDY #$13              
  $0950: 20 76 0A  JSR L_0A76            
  $0953: 8A        TXA                   
  $0954: A0 0C     LDY #$0C              
  $0956: 91 48     STA ($48),Y           
  $0958: 6C 4C 00  JMP ($004C)            ; indirect jump
L_095B:
  $095B: C9 FF     CMP #$FF              
  $095D: F0 E2     BEQ L_0941            
  $095F: A0 0B     LDY #$0B              
  $0961: 91 48     STA ($48),Y           
  $0963: AA        TAX                   
  $0964: A0 0A     LDY #$0A              
  $0966: B1 48     LDA ($48),Y           
  $0968: D0 06     BNE L_0970            
  $096A: 8A        TXA                   
  $096B: A0 09     LDY #$09              
  $096D: 20 3B 09  JSR L_093B            
L_0970:
  $0970: A0 01     LDY #$01              
  $0972: B1 4C     LDA ($4C),Y           
  $0974: 88        DEY                   
  $0975: 20 B2 0A  JSR L_0AB2            
  $0978: C8        INY                   
  $0979: C8        INY                   
  $097A: B1 4C     LDA ($4C),Y           
  $097C: 88        DEY                   
  $097D: 20 B2 0A  JSR L_0AB2            
  $0980: 20 1A 0B  JSR L_0B1A            
  $0983: A0 00     LDY #$00              
  $0985: B1 4C     LDA ($4C),Y           
  $0987: 10 4D     BPL L_09D6            
  $0989: C9 FF     CMP #$FF              
  $098B: F0 49     BEQ L_09D6            
  $098D: 29 7F     AND #$7F              
  $098F: 48        PHA                   
  $0990: 20 22 0B  JSR L_0B22            
  $0993: 68        PLA                   
  $0994: 48        PHA                   
  $0995: 29 81     AND #$81              
  $0997: F0 06     BEQ L_099F            
  $0999: 20 72 0A  JSR L_0A72            
  $099C: 20 B8 08  JSR L_08B8            
L_099F:
  $099F: 68        PLA                   
  $09A0: 48        PHA                   
  $09A1: 29 02     AND #$02              
  $09A3: F0 03     BEQ L_09A8            
  $09A5: 20 E8 09  JSR L_09E8            
L_09A8:
  $09A8: 68        PLA                   
  $09A9: 48        PHA                   
  $09AA: 29 84     AND #$84              
  $09AC: F0 03     BEQ L_09B1            
  $09AE: 20 F5 09  JSR L_09F5            
L_09B1:
  $09B1: 68        PLA                   
  $09B2: 48        PHA                   
  $09B3: 29 88     AND #$88              
  $09B5: F0 03     BEQ L_09BA            
  $09B7: 20 08 0A  JSR L_0A08            
L_09BA:
  $09BA: 68        PLA                   
  $09BB: 48        PHA                   
  $09BC: 29 90     AND #$90              
  $09BE: F0 03     BEQ L_09C3            
  $09C0: 20 14 0A  JSR L_0A14            
L_09C3:
  $09C3: 68        PLA                   
  $09C4: 48        PHA                   
  $09C5: 29 A0     AND #$A0              
  $09C7: F0 03     BEQ L_09CC            
  $09C9: 20 66 0A  JSR L_0A66            
L_09CC:
  $09CC: 68        PLA                   
  $09CD: 48        PHA                   
  $09CE: 29 C0     AND #$C0              
  $09D0: F0 03     BEQ L_09D5            
  $09D2: 20 27 0A  JSR L_0A27            
L_09D5:
  $09D5: 68        PLA                   
L_09D6:
  $09D6: 20 DF 09  JSR L_09DF            
L_09D9:
  $09D9: A9 EA     LDA #$EA              
  $09DB: 8D 37 08  STA L_0837            
  $09DE: 60        RTS                   
L_09DF:
  $09DF: A0 04     LDY #$04              
  $09E1: B1 48     LDA ($48),Y           
  $09E3: 09 01     ORA #$01              
  $09E5: 4C B2 0A  JMP L_0AB2            
L_09E8:
  $09E8: A0 01     LDY #$01              
  $09EA: B1 4C     LDA ($4C),Y           
  $09EC: 48        PHA                   
  $09ED: 88        DEY                   
  $09EE: B1 4C     LDA ($4C),Y           
  $09F0: A0 05     LDY #$05              
  $09F2: 4C FF 09  JMP L_09FF            
L_09F5:
  $09F5: A0 01     LDY #$01              
  $09F7: B1 4C     LDA ($4C),Y           
  $09F9: 48        PHA                   
  $09FA: 88        DEY                   
  $09FB: B1 4C     LDA ($4C),Y           
  $09FD: A0 07     LDY #$07              
L_09FF:
  $09FF: 91 48     STA ($48),Y           
  $0A01: 68        PLA                   
  $0A02: C8        INY                   
  $0A03: 91 48     STA ($48),Y           
  $0A05: 4C 1E 0B  JMP L_0B1E            
L_0A08:
  $0A08: A0 00     LDY #$00              
  $0A0A: B1 4C     LDA ($4C),Y           
  $0A0C: A0 09     LDY #$09              
  $0A0E: 20 3B 09  JSR L_093B            
  $0A11: 4C 22 0B  JMP L_0B22            
L_0A14:
  $0A14: A0 01     LDY #$01              
  $0A16: B1 4C     LDA ($4C),Y           
  $0A18: 48        PHA                   
  $0A19: 88        DEY                   
  $0A1A: B1 4C     LDA ($4C),Y           
  $0A1C: A0 05     LDY #$05              
  $0A1E: 91 4A     STA ($4A),Y           
  $0A20: 68        PLA                   
  $0A21: C8        INY                   
  $0A22: 91 4A     STA ($4A),Y           
  $0A24: 4C 1E 0B  JMP L_0B1E            
L_0A27:
  $0A27: A0 00     LDY #$00              
  $0A29: B1 4C     LDA ($4C),Y           
  $0A2B: F0 2A     BEQ L_0A57            
  $0A2D: AA        TAX                   
  $0A2E: A0 0C     LDY #$0C              
  $0A30: B1 48     LDA ($48),Y           
  $0A32: C9 FF     CMP #$FF              
  $0A34: F0 0C     BEQ L_0A42            
  $0A36: AA        TAX                   
  $0A37: 48        PHA                   
  $0A38: 68        PLA                   
  $0A39: D0 07     BNE L_0A42            
  $0A3B: A9 FF     LDA #$FF              
  $0A3D: 91 48     STA ($48),Y           
  $0A3F: 4C 22 0B  JMP L_0B22            
L_0A42:
  $0A42: CA        DEX                   
  $0A43: 8A        TXA                   
  $0A44: 91 48     STA ($48),Y           
  $0A46: A0 0E     LDY #$0E              
  $0A48: B1 48     LDA ($48),Y           
  $0A4A: 48        PHA                   
  $0A4B: 88        DEY                   
  $0A4C: B1 48     LDA ($48),Y           
  $0A4E: A0 11     LDY #$11              
  $0A50: 91 48     STA ($48),Y           
  $0A52: C8        INY                   
  $0A53: 68        PLA                   
  $0A54: 91 48     STA ($48),Y           
  $0A56: 60        RTS                   
L_0A57:
  $0A57: 20 22 0B  JSR L_0B22            
  $0A5A: A0 0D     LDY #$0D              
  $0A5C: A5 4C     LDA $4C               
  $0A5E: 91 48     STA ($48),Y           
  $0A60: C8        INY                   
  $0A61: A5 4D     LDA $4D               
  $0A63: 91 48     STA ($48),Y           
  $0A65: 60        RTS                   
L_0A66:
  $0A66: A0 00     LDY #$00              
  $0A68: B1 4C     LDA ($4C),Y           
  $0A6A: A0 04     LDY #$04              
  $0A6C: 20 B2 0A  JSR L_0AB2            
  $0A6F: 4C 22 0B  JMP L_0B22            
L_0A72:
  $0A72: A0 08     LDY #$08              
  $0A74: A2 03     LDX #$03              
L_0A76:
  $0A76: A9 00     LDA #$00              
L_0A78:
  $0A78: 91 48     STA ($48),Y           
  $0A7A: 88        DEY                   
  $0A7B: CA        DEX                   
  $0A7C: 10 FA     BPL L_0A78            
L_0A7E:
  $0A7E: 60        RTS                   
L_0A7F:
  $0A7F: A0 0B     LDY #$0B              
  $0A81: B1 48     LDA ($48),Y           
  $0A83: C9 FE     CMP #$FE              
  $0A85: B0 F7     BCS L_0A7E            
  $0A87: 69 FF     ADC #$FF              
  $0A89: 91 48     STA ($48),Y           
  $0A8B: D0 03     BNE L_0A90            
  $0A8D: 4C 15 09  JMP L_0915            
L_0A90:
  $0A90: A0 00     LDY #$00              
  $0A92: B1 48     LDA ($48),Y           
  $0A94: C8        INY                   
  $0A95: 11 48     ORA ($48),Y           
  $0A97: F0 1D     BEQ L_0AB6            
  $0A99: 20 B7 0A  JSR L_0AB7            
  $0A9C: 20 C5 0A  JSR L_0AC5            
  $0A9F: A0 09     LDY #$09              
  $0AA1: B1 48     LDA ($48),Y           
  $0AA3: F0 11     BEQ L_0AB6            
  $0AA5: 38        SEC                   
  $0AA6: E9 01     SBC #$01              
  $0AA8: 91 48     STA ($48),Y           
  $0AAA: D0 0A     BNE L_0AB6            
L_0AAC:
  $0AAC: A0 04     LDY #$04              
  $0AAE: B1 48     LDA ($48),Y           
  $0AB0: 29 FE     AND #$FE              
L_0AB2:
  $0AB2: 91 48     STA ($48),Y           
  $0AB4: 91 4A     STA ($4A),Y           
L_0AB6:
  $0AB6: 60        RTS                   
L_0AB7:
  $0AB7: A0 05     LDY #$05              
  $0AB9: B1 48     LDA ($48),Y           
  $0ABB: F0 F9     BEQ L_0AB6            
  $0ABD: 20 FF 0A  JSR L_0AFF            
  $0AC0: D0 F4     BNE L_0AB6            
  $0AC2: 4C D0 0A  JMP L_0AD0            
L_0AC5:
  $0AC5: A0 07     LDY #$07              
  $0AC7: B1 48     LDA ($48),Y           
  $0AC9: F0 EB     BEQ L_0AB6            
  $0ACB: 20 FF 0A  JSR L_0AFF            
  $0ACE: D0 E6     BNE L_0AB6            
L_0AD0:
  $0AD0: B1 48     LDA ($48),Y           
  $0AD2: 85 4E     STA $4E               
  $0AD4: 08        PHP                   
  $0AD5: 98        TYA                   
  $0AD6: 38        SEC                   
  $0AD7: E9 06     SBC #$06              
  $0AD9: A8        TAY                   
  $0ADA: B1 48     LDA ($48),Y           
  $0ADC: 28        PLP                   
  $0ADD: 30 10     BMI L_0AEF            
  $0ADF: 18        CLC                   
  $0AE0: 65 4E     ADC $4E               
  $0AE2: 20 B2 0A  JSR L_0AB2            
  $0AE5: 90 CF     BCC L_0AB6            
  $0AE7: C8        INY                   
  $0AE8: B1 48     LDA ($48),Y           
  $0AEA: 69 00     ADC #$00              
  $0AEC: 4C B2 0A  JMP L_0AB2            
L_0AEF:
  $0AEF: 18        CLC                   
  $0AF0: 65 4E     ADC $4E               
  $0AF2: 20 B2 0A  JSR L_0AB2            
  $0AF5: B0 BF     BCS L_0AB6            
  $0AF7: C8        INY                   
  $0AF8: B1 48     LDA ($48),Y           
  $0AFA: E9 00     SBC #$00              
  $0AFC: 4C B2 0A  JMP L_0AB2            
L_0AFF:
  $0AFF: 48        PHA                   
  $0B00: 29 0F     AND #$0F              
  $0B02: 85 4E     STA $4E               
  $0B04: 68        PLA                   
  $0B05: 29 F0     AND #$F0              
  $0B07: 38        SEC                   
  $0B08: E9 10     SBC #$10              
  $0B0A: 08        PHP                   
  $0B0B: D0 06     BNE L_0B13            
  $0B0D: A5 4E     LDA $4E               
  $0B0F: 0A        ASL A                 
  $0B10: 0A        ASL A                 
  $0B11: 0A        ASL A                 
  $0B12: 0A        ASL A                 
L_0B13:
  $0B13: 05 4E     ORA $4E               
  $0B15: 91 48     STA ($48),Y           
  $0B17: C8        INY                   
  $0B18: 28        PLP                   
  $0B19: 60        RTS                   
L_0B1A:
  $0B1A: A9 03     LDA #$03              
  $0B1C: 10 06     BPL L_0B24            
L_0B1E:
  $0B1E: A9 02     LDA #$02              
  $0B20: 10 02     BPL L_0B24            
L_0B22:
  $0B22: A9 01     LDA #$01              
L_0B24:
  $0B24: A0 11     LDY #$11              
  $0B26: 18        CLC                   
  $0B27: 71 48     ADC ($48),Y           
  $0B29: 91 48     STA ($48),Y           
  $0B2B: 85 4C     STA $4C               
  $0B2D: C8        INY                   
  $0B2E: A9 00     LDA #$00              
  $0B30: 71 48     ADC ($48),Y           
  $0B32: 91 48     STA ($48),Y           
  $0B34: 85 4D     STA $4D               
  $0B36: 60        RTS                   
  $0B37:  .byte $A0, $0B, $A9, $00, $91, $48, $88, $10 ; |.....H..|
  $0B3F:  .byte $FB, $60                               ; |.`|
L_0B41:
  $0B41: 20 0F 08  JSR L_080F            
  $0B44: 20 5B 0B  JSR L_0B5B            
  $0B47: 20 6C 0B  JSR L_0B6C            
  $0B4A: 20 53 08  JSR L_0853            
  $0B4D: A9 4A     LDA #$4A               ; 'J'
  $0B4F: 48        PHA                   
  $0B50: A9 0B     LDA #$0B              
  $0B52: 48        PHA                   
  $0B53: A9 00     LDA #$00              
  $0B55: 48        PHA                   
  $0B56: A9 0C     LDA #$0C              
  $0B58: 4C CF 08  JMP L_08CF            
L_0B5B:
  $0B5B: 20 61 08  JSR L_0861            
  $0B5E: A9 5B     LDA #$5B               ; '['
  $0B60: 48        PHA                   
  $0B61: A9 0B     LDA #$0B              
  $0B63: 48        PHA                   
  $0B64: A9 89     LDA #$89              
  $0B66: 48        PHA                   
  $0B67: A9 0C     LDA #$0C              
  $0B69: 4C CF 08  JMP L_08CF            
L_0B6C:
  $0B6C: 20 6F 08  JSR L_086F            
  $0B6F: A9 6C     LDA #$6C               ; 'l'
  $0B71: 48        PHA                   
  $0B72: A9 0B     LDA #$0B              
  $0B74: 48        PHA                   
  $0B75: A9 36     LDA #$36               ; '6'
  $0B77: 48        PHA                   
  $0B78: A9 0D     LDA #$0D              
  $0B7A: 4C CF 08  JMP L_08CF            
L_0B7D:
  $0B7D: A9 60     LDA #$60               ; '`'
  $0B7F: 8D 37 08  STA L_0837            
  $0B82: AD 25 0E  LDA D_0E25            
  $0B85: A2 09     LDX #$09              
  $0B87: 20 C0 0B  JSR L_0BC0            
  $0B8A: AD 27 0E  LDA D_0E27            
  $0B8D: A2 0B     LDX #$0B              
  $0B8F: 20 C0 0B  JSR L_0BC0            
  $0B92: E8        INX                   
  $0B93: A9 FF     LDA #$FF              
  $0B95: 20 C0 0B  JSR L_0BC0            
  $0B98: A9 00     LDA #$00              
  $0B9A: A2 06     LDX #$06              
  $0B9C: 20 C0 0B  JSR L_0BC0            
  $0B9F: A9 D7     LDA #$D7              
  $0BA1: 8D 2D 0E  STA D_0E2D            
  $0BA4: A9 0D     LDA #$0D              
  $0BA6: 8D 2E 0E  STA D_0E2E            
  $0BA9: A9 E2     LDA #$E2              
  $0BAB: 8D 40 0E  STA D_0E40            
  $0BAE: A9 0D     LDA #$0D              
  $0BB0: 8D 41 0E  STA D_0E41            
  $0BB3: A9 F7     LDA #$F7              
  $0BB5: 8D 53 0E  STA D_0E53            
  $0BB8: A9 0D     LDA #$0D              
  $0BBA: 8D 54 0E  STA D_0E54            
  $0BBD: 4C D9 09  JMP L_09D9            
L_0BC0:
  $0BC0: 9D 1C 0E  STA D_0E1C,X          
  $0BC3: 9D 2F 0E  STA D_0E2F,X          
  $0BC6: 9D 42 0E  STA D_0E42,X          
  $0BC9: 60        RTS                   
L_0BCA:
  $0BCA: 20 D8 0B  JSR L_0BD8            
  $0BCD: 20 53 08  JSR L_0853            
  $0BD0: A9 E3     LDA #$E3              
  $0BD2: 48        PHA                   
  $0BD3: A9 0B     LDA #$0B              
  $0BD5: 4C C5 08  JMP L_08C5            
L_0BD8:
  $0BD8: 20 61 08  JSR L_0861            
  $0BDB: A9 F0     LDA #$F0              
  $0BDD: 48        PHA                   
  $0BDE: A9 0B     LDA #$0B              
  $0BE0: 4C C5 08  JMP L_08C5            
  $0BE3:  .byte $48, $EE, $23, $BE, $11, $C0, $11, $9F ; |H.#.....|
  $0BEB:  .byte $02, $11, $11, $41, $00, $04, $3E, $80 ; |...A..>.|
  $0BF3:  .byte $BA, $11, $80, $02, $11, $11, $15, $03 ; |........|
  $0BFB:  .byte $EE, $33, $C0, $0A, $00, $1E, $60, $06 ; |.3....`.|
  $0C03:  .byte $BD, $11, $0F, $07, $00, $F4, $41, $0F ; |......A.|
  $0C0B:  .byte $B8, $05, $0F, $CF, $04, $1E, $60, $06 ; |......`.|
  $0C13:  .byte $0F, $35, $07, $0F, $A3, $07, $1E, $60 ; |.5.....`|
  $0C1B:  .byte $06, $0F, $CF, $04, $0F, $B8, $05, $1E ; |........|
  $0C23:  .byte $60, $06, $0F, $35, $07, $0F, $B8, $05 ; |`..5....|
  $0C2B:  .byte $C0, $06, $1E, $60, $06, $88, $FF, $1E ; |...`....|
  $0C33:  .byte $B8, $05, $1E, $D1, $03, $1E, $CF, $04 ; |........|
  $0C3B:  .byte $1E, $B8, $05, $1E, $60, $06, $1E, $60 ; |....`..`|
  $0C43:  .byte $06, $1E, $B8, $05, $C0, $00, $1E, $60 ; |.......`|
  $0C4B:  .byte $06, $88, $07, $0F, $B8, $05, $0F, $CF ; |........|
  $0C53:  .byte $04, $1E, $60, $06, $0F, $35, $07, $0F ; |..`..5..|
  $0C5B:  .byte $A3, $07, $C0, $01, $1E, $D1, $03, $88 ; |........|
  $0C63:  .byte $FF, $1E, $9A, $03, $1E, $D1, $03, $1E ; |........|
  $0C6B:  .byte $60, $06, $3C, $9A, $03, $3C, $DC, $02 ; |`.<..<..|
  $0C73:  .byte $78, $60, $06, $B5, $11, $1F, $40, $FF ; |x`....@.|
  $0C7B:  .byte $41, $78, $30, $03, $85, $11, $1F, $78 ; |Ax0....x|
  $0C83:  .byte $30, $03, $85, $11, $1F, $FF, $F0, $00 ; |0.......|
  $0C8B:  .byte $7F, $BA, $11, $89, $FF, $93, $FF, $15 ; |........|
  $0C93:  .byte $78, $30, $03, $B5, $11, $1F, $40, $FA ; |x0....@.|
  $0C9B:  .byte $41, $1E, $A3, $07, $90, $00, $FA, $1E ; |A.......|
  $0CA3:  .byte $35, $07, $1E, $A3, $07, $1E, $60, $06 ; |5.....`.|
  $0CAB:  .byte $1E, $35, $07, $1E, $B8, $05, $3C, $60 ; |.5....<`|
  $0CB3:  .byte $06, $88, $1E, $78, $30, $03, $DD, $11 ; |...x0...|
  $0CBB:  .byte $1F, $FF, $40, $FA, $00, $0F, $A3, $07 ; |..@.....|
  $0CC3:  .byte $BF, $81, $F1, $11, $1F, $1E, $00, $F8 ; |........|
  $0CCB:  .byte $41, $2D, $35, $07, $81, $0F, $A3, $07 ; |A-5.....|
  $0CD3:  .byte $86, $81, $D2, $11, $1F, $2D, $60, $06 ; |.....-`.|
  $0CDB:  .byte $81, $0F, $35, $07, $86, $81, $CA, $11 ; |..5.....|
  $0CE3:  .byte $1F, $2D, $B8, $05, $81, $3C, $60, $06 ; |.-...<`.|
  $0CEB:  .byte $9D, $11, $1F, $2D, $00, $F8, $1E, $A3 ; |...-....|
  $0CF3:  .byte $07, $9D, $11, $1F, $0F, $00, $F8, $0F ; |........|
  $0CFB:  .byte $A3, $07, $9D, $11, $1F, $FF, $00, $F7 ; |........|
  $0D03:  .byte $0F, $92, $08, $0F, $A3, $07, $0F, $35 ; |.......5|
  $0D0B:  .byte $07, $0F, $60, $06, $0F, $B8, $05, $1E ; |..`.....|
  $0D13:  .byte $35, $07, $88, $0F, $1E, $A3, $07, $2D ; |5......-|
  $0D1B:  .byte $35, $07, $88, $1E, $0F, $60, $06, $88 ; |5....`..|
  $0D23:  .byte $04, $78, $60, $06, $9D, $11, $1F, $FF ; |.x`.....|
  $0D2B:  .byte $00, $FA, $78, $30, $03, $C0, $01, $78 ; |..x0...x|
  $0D33:  .byte $30, $03, $FF, $F0, $00, $8E, $BA, $11 ; |0.......|
  $0D3B:  .byte $89, $FF, $93, $FF, $15, $78, $00, $38 ; |.....x.8|
  $0D43:  .byte $A8, $04, $81, $1E, $8D, $1E, $B9, $0F ; |........|
  $0D4B:  .byte $00, $F8, $11, $1E, $D6, $1C, $1E, $8D ; |........|
  $0D53:  .byte $1E, $1E, $80, $19, $1E, $D6, $1C, $1E ; |........|
  $0D5B:  .byte $E3, $16, $3C, $80, $19, $88, $2D, $78 ; |..<...-x|
  $0D63:  .byte $30, $03, $FD, $11, $1F, $FF, $00, $FA ; |0.......|
  $0D6B:  .byte $41, $00, $0F, $8D, $1E, $BB, $81, $C2 ; |A.......|
  $0D73:  .byte $1E, $00, $F8, $11, $2D, $D6, $1C, $81 ; |....-...|
  $0D7B:  .byte $0F, $8D, $1E, $82, $81, $80, $2D, $80 ; |......-.|
  $0D83:  .byte $19, $81, $0F, $D6, $1C, $83, $81, $80 ; |........|
  $0D8B:  .byte $2D, $E3, $16, $81, $3C, $80, $19, $88 ; |-...<...|
  $0D93:  .byte $2D, $1E, $7D, $26, $9D, $11, $1F, $0F ; |-.}&....|
  $0D9B:  .byte $00, $F8, $0F, $7D, $26, $88, $04, $0F ; |...}&...|
  $0DA3:  .byte $C7, $28, $0F, $7D, $26, $0F, $4A, $22 ; |.(.}&.J"|
  $0DAB:  .byte $0F, $8D, $1E, $0F, $D6, $1C, $1E, $4A ; |.......J|
  $0DB3:  .byte $22, $88, $0F, $1E, $7D, $26, $2D, $4A ; |"...}&-J|
  $0DBB:  .byte $22, $88, $1E, $0F, $8D, $1E, $88, $04 ; |".......|
  $0DC3:  .byte $1E, $8D, $1E, $88, $FF, $5A, $60, $06 ; |.....Z`.|
  $0DCB:  .byte $B5, $11, $1F, $00, $FA, $41, $78, $60 ; |.....Ax`|
  $0DD3:  .byte $06, $C0, $01, $FF, $F0, $20, $00, $BA ; |..... ..|
  $0DDB:  .byte $11, $7F, $30, $93, $FF, $81, $00, $78 ; |..0....x|
  $0DE3:  .byte $00, $AF, $BA, $11, $80, $3C, $93, $FD ; |.....<..|
  $0DEB:  .byte $11, $78, $20, $00, $BA, $11, $7F, $30 ; |.x ....0|
  $0DF3:  .byte $93, $FA, $81, $00, $80, $00, $29, $BA ; |......).|
  $0DFB:  .byte $11, $7F, $FF, $93, $FF, $15, $5A, $00 ; |......Z.|
  $0E03:  .byte $20, $BA, $11, $7F, $30, $93, $FA, $81 ; | ...0...|
  $0E0B:  .byte $0F, $CF, $04, $BD, $11, $0F, $07, $33 ; |.......3|
  $0E13:  .byte $F4, $41, $0F, $B8, $05, $1E, $60, $06 ; |.A....`.|
  $0E1B:  .byte $00                                    ; |.|
D_0E1C:
  $0E1C:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $0E24:  .byte $00                                    ; |.|
D_0E25:
  $0E25:  .byte $00, $00                               ; |..|
D_0E27:
  $0E27:  .byte $FF                                    ; |.|
D_0E28:
  $0E28:  .byte $FF, $00, $00, $00, $00                ; |.....|
D_0E2D:
  $0E2D:  .byte $00                                    ; |.|
D_0E2E:
  $0E2E:  .byte $00                                    ; |.|
D_0E2F:
  $0E2F:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $0E37:  .byte $00, $00, $00                          ; |...|
D_0E3A:
  $0E3A:  .byte $FF                                    ; |.|
D_0E3B:
  $0E3B:  .byte $FF, $00, $00, $00, $00                ; |.....|
D_0E40:
  $0E40:  .byte $00                                    ; |.|
D_0E41:
  $0E41:  .byte $00                                    ; |.|
D_0E42:
  $0E42:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $0E4A:  .byte $00, $00, $00                          ; |...|
D_0E4D:
  $0E4D:  .byte $FF                                    ; |.|
D_0E4E:
  $0E4E:  .byte $FF, $00, $00, $00, $00                ; |.....|
D_0E53:
  $0E53:  .byte $00                                    ; |.|
D_0E54:
  $0E54:  .byte $00, $00, $00                          ; |...|
D_0E57:
  $0E57:  .byte $00                                    ; |.|
D_0E58:
  $0E58:  .byte $00, $00, $00                          ; |...|
