#!/usr/bin/env python3
"""Weapons, enemy aircraft/SAM stats, difficulty & theater mission-config extractor for C64 Project: Stealth Fighter.

Reads directly from `data/extract/in`, `data/extract/br`, and `data/extract/ai0`-`ai3` (read-only).
Verified against `in.asm` ($3900-$5A7F) and `br.asm` ($95F2 2D struct-array indexer: `base + 1 + col*elem_sz + row*base[0]`).

Extracts:
  - 18 internal-bay weapons (`in` $4048, stride 25): HUD name, ammo count, category, armor hit bitmask,
    min/max release altitude, guidance & ballistics parameters
  - 15 enemy aircraft stat profiles (`in` $4392, stride 6)
  - 9 SAM / AAA radar stat profiles (`in` $43FA, stride 5)
  - 3 landing difficulty tables (`in` $3D79, stride 9)
  - 9 tension x enemy-quality matrices (`in` $3D95, stride 10)
  - 5 theater mission/airspace config blocks (`in` $3DE2, stride 87; incl. friendly airspace boxes $F0D5-$F0E5)
  - 4 AI profile binaries (`ai0`-`ai3`, 289 bytes each)

Usage:
  python3 tools/extract_missions.py --list
  python3 tools/extract_missions.py --all --out build/world
"""

from __future__ import annotations

import argparse
import json
from pathlib import Path
from typing import Any

IN_BASE = 0x3900
BR_BASE = 0x5C00
NG_BASE = 0xA000
RECON_MISSION_TYPES = {5, 6, 7, 8, 9, 15, 16, 17, 21}

THEATER_NAMES = (
    "Libya (Training)",
    "Libya",
    "Persian Gulf",
    "North Cape",
    "Central Europe",
    "Libya (Training Dress Rehearsal Override)",
)

WEAPON_FULL_NAMES = (
    "AIM-9M Sidewinder",
    "AIM-120A AMRAAM",
    "AGM-88A HARM",
    "Penguin-3 ASM",
    "AGM-84A Harpoon",
    "AGM-65D Maverick",
    "GBU-12 Paveway",
    "Mk 20 Rockeye",
    "Durandal Bomb",
    "Mk 82-0 Slick",
    "Mk 82-1 Snakeye",
    "Mk 20 Rockeye II",
    "Mk 122 Fireye",
    "CBU-72 FAE",
    "Mk 35 IN Cluster",
    "ISC B-1 Minelets",
    "135mm/IR Camera",
    "1500 lbs Fuel Tank",
)

# Verified against `br` ($8876 fighter names) and `za`-`zm` (`tools/extract_3d.py` AIRCRAFT_CATALOG)
AIRCRAFT_STAT_NAMES = (
    "(none)",
    "F-19 Stealth Fighter",
    "Tu-95D/H Bear",
    "Il-76 Mainstay",
    "An-72 Coaler",
    "P-3 Orion",
    "C-130 Hercules",
    "MiG-23 Flogger",
    "MiG-25 Foxbat",
    "MiG-29 Fulcrum",
    "MiG-31 Foxhound",
    "Su-27 Flanker",
    "Yak-38 Forger",
    "F-4E Phantom II",
    "F-5E Tiger II",
)


def _rd(buf: bytes, base: int, addr: int, n: int) -> bytes:
    off = addr - base
    return buf[off : off + n]


def decode_weapons(in_body: bytes) -> list[dict[str, Any]]:
    """Decode all 18 weapons from `in` at $4048 (1-byte header + 18 x 25-byte records)."""
    weapons: list[dict[str, Any]] = []
    for i in range(18):
        rec = _rd(in_body, IN_BASE, 0x4049 + i * 25, 25)
        name_len = rec[0]
        hud_name = rec[1:11].decode("ascii", errors="replace").strip()
        flags = rec[11]
        ammo_count = (flags >> 2) & 0x07
        cat_bits = flags & 0xE0
        if i == 16:
            category = "camera"
        elif i == 17:
            category = "fuel_tank"
        elif cat_bits == 0x80:
            category = "air_to_air"
        elif cat_bits == 0x40:
            category = "guided_air_to_ground"
        else:
            category = "bomb_unguided"

        min_alt = rec[19] | (rec[20] << 8)
        max_alt = rec[21] | (rec[22] << 8)

        weapons.append({
            "id": i,
            "full_name": WEAPON_FULL_NAMES[i],
            "hud_name": hud_name,
            "hud_name_len": name_len,
            "category": category,
            "ammo_per_bay": ammo_count,
            "flags_byte_CE02": flags,
            "is_guided": rec[12] != 0xFF,
            "guidance_params_CE62_CE57": list(rec[12:18]),
            "armor_hit_mask_CF6D": rec[18],
            "min_release_alt_CF5C": min_alt,
            "max_release_alt_CF64": max_alt,
            "ballistic_params_CF94_CF98": [rec[23], rec[24]],
        })
    return weapons


def decode_enemies(in_body: bytes, extract_dir: Path) -> dict[str, Any]:
    # Verified `in.asm:$3B76-$3BA8`: 6-byte aircraft profiles at $4393
    # [radar_range_bucket, aam_range_bucket, patrol_throttle, corner_throttle, burner_throttle, ir_split_bucket]
    aircraft = []
    for i in range(15):
        rec = list(_rd(in_body, IN_BASE, 0x4393 + i * 6, 6))
        aircraft.append({
            "id": i,
            "label_hint": AIRCRAFT_STAT_NAMES[i] if i < len(AIRCRAFT_STAT_NAMES) else f"ac_{i}",
            "raw_6bytes": rec,
            "radar_range_bucket": rec[0],
            "aam_range_bucket": rec[1],
            "patrol_throttle": rec[2],
            "corner_throttle": rec[3],
            "burner_throttle": rec[4],
            "ir_split_bucket": rec[5],
        })

    # Verified `in.asm`: 5-byte enemy AAM profiles at $43FB
    # [speed, agility, flight_ticks, homing_flags (0x21=IR / 0x41=Radar), max_alt]
    sams = []
    for i in range(9):
        rec = list(_rd(in_body, IN_BASE, 0x43FB + i * 5, 5))
        sams.append({
            "id": i,
            "raw_5bytes": rec,
            "speed": rec[0],
            "agility": rec[1],
            "flight_ticks": rec[2],
            "homing_flags": rec[3],
            "max_alt": rec[4],
        })

    ai_profiles = []
    for i in range(4):
        raw = (extract_dir / f"ai{i}").read_bytes()[2:]
        ai_profiles.append({
            "file": f"ai{i}",
            "size_bytes": len(raw),
            "runtime_addr": "$8010",
            "bytes": list(raw),
        })

    return {
        "aircraft_stats_4392": aircraft,
        "sam_stats_43FA": sams,
        # in:$3BFD indexes $4435 (stride 7) with each of the four br system IDs.
        "ground_systems_4435": [
            list(_rd(in_body, IN_BASE, 0x4436 + i * 7, 7)) for i in range(17)
        ],
        "ai_profiles": ai_profiles,
    }


def decode_mission_configs(in_body: bytes) -> dict[str, Any]:
    # 3 landing difficulty tables ($3D79 header + 3 x 9B)
    landing_modes = []
    for idx, name in enumerate(("No Crashes", "Easy Landings", "Realistic Landings")):
        rec = list(_rd(in_body, IN_BASE, 0x3D7A + idx * 9, 9))
        landing_modes.append({"id": idx, "name": name, "params_9bytes": rec})

    # 9 tension x quality tables ($3D95 header + 9 x 10B)
    tensions = ("Cold War", "Limited War", "Conventional War")
    qualities = ("Green", "Regular", "Veteran")
    threat_matrix = []
    for t_i, t_name in enumerate(tensions):
        for q_i, q_name in enumerate(qualities):
            idx = t_i * 3 + q_i
            rec = list(_rd(in_body, IN_BASE, 0x3D96 + idx * 10, 10))
            threat_matrix.append({
                "index": idx,
                "tension": t_name,
                "enemy_quality": q_name,
                "params_10bytes": rec,
            })

    # 6 theater staging blocks ($3DE2 header + 6 x 87B -> copied to $CED5-$CF2B -> $F0D5-$F12B!)
    # Note from m.asm $3EF9-$3F14:
    #   $F0D5 = num_friendly_boxes - 1 (max 4 boxes)
    #   $F0D6..$F0D9 = box X_HI min[0..3]
    #   $F0DA..$F0DD = box X_HI max[0..3]
    #   $F0DE..$F0E1 = box Y_HI min[0..3]
    #   $F0E2..$F0E5 = box Y_HI max[0..3]
    theaters = []
    for r in range(6):
        rec = _rd(in_body, IN_BASE, 0x3DE3 + r * 87, 87)
        n_boxes = min(4, rec[0] + 1) if rec[0] < 4 else 0
        boxes = []
        for b in range(n_boxes):
            boxes.append({
                "x_hi_min": rec[1 + b],
                "x_hi_max": rec[5 + b],
                "y_hi_min": rec[9 + b],
                "y_hi_max": rec[13 + b],
            })
        sam_table = list(_rd(in_body, IN_BASE, 0x4219 + r * 31, 31)) if r < 5 else []
        extra_8b = list(_rd(in_body, IN_BASE, 0x4013 + r * 8, 8)) if r < 5 else []
        theaters.append({
            "index": r,
            "name": THEATER_NAMES[r],
            "friendly_airspace_boxes": boxes,
            "staging_block_87bytes": list(rec),
            "sam_site_indices_31bytes": sam_table,
            "ground_site_roles": list(_rd(in_body, IN_BASE, 0x42B5 + r * 27, 27)) if r < 5 else [],
            "theater_extra_8bytes": extra_8b,
        })

    return {
        "landing_modes": landing_modes,
        "tension_quality_matrix": threat_matrix,
        "theater_configs": theaters,
    }


def _read_br_str(br_body: bytes, addr: int) -> str:
    """Decode a MicroProse `$03`-prefixed, null-terminated briefing string from `br` ($5C00+).

    Bit 7 is a color-highlight attribute; `+` ($2B) renders as `-` in MicroProse's C64 font.
    """
    off = addr - BR_BASE
    if off < 0 or off >= len(br_body):
        return ""
    if br_body[off] in (1, 2, 3):
        off += 1
    chars: list[str] = []
    while off < len(br_body) and br_body[off] != 0:
        b = br_body[off] & 0x7F
        if b == 0x2B:
            b = 0x2D
        if 32 <= b < 127:
            chars.append(chr(b))
        off += 1
    return "".join(chars)


def decode_br_missions(br_body: bytes) -> dict[str, Any]:
    """Decode the complete handcrafted MicroProse mission database from `br` ($5C00-$9ED3)."""

    def rd(addr: int) -> int:
        return br_body[addr - BR_BASE]

    def rd16(addr: int) -> int:
        return rd(addr) | (rd(addr + 1) << 8)

    # 1. 23 Mission Types (prefix $96F2, suffix $9721, day/night $5EEE, tension masks $5F35, default bays $8B72)
    mission_types: list[dict[str, Any]] = []
    for mt in range(23):
        prefix = _read_br_str(br_body, rd16(0x96F2 + 1 + mt * 2))
        suffix = _read_br_str(br_body, rd16(0x9721 + 1 + mt * 2))
        night_eligible = rd(0x5EEE + mt) != 0
        tension_by_region = [rd(0x5F35 + 1 + reg * 23 + mt) for reg in range(5)]
        default_bays_by_region = [
            [rd(0x8B72 + 1 + reg * 92 + mt * 4 + b) for b in range(4)]
            for reg in range(5)
        ]
        mission_types.append({
            "id": mt,
            "prefix": prefix,
            "suffix": suffix,
            "night_eligible": night_eligible,
            "is_air_to_air": mt <= 4,
            "is_recon": mt in RECON_MISSION_TYPES,
            "tension_masks_by_region": tension_by_region,
            "default_bays_by_region": default_bays_by_region,
        })

    # 2. 25 Named Airbases & Carriers ($8399, elem=8: name_ptr, x_lo, x_hi, y_lo, y_hi, hdg_byte, flags)
    airbases: list[dict[str, Any]] = []
    for base_id in range(1, 26):
        a = 0x8399 + 1 + base_id * 8
        name = _read_br_str(br_body, rd16(a)).strip()
        x = rd(a + 2) | (rd(a + 3) << 8)
        y = rd(a + 4) | (rd(a + 5) << 8)
        hdg_byte = rd(a + 6)
        flags = rd(a + 7)
        airbases.append({
            "id": base_id,
            "name": name,
            "x": x,
            "y": y,
            "heading_byte": hdg_byte,
            "is_carrier": flags == 0,
            "flags": flags,
        })

    # 3. Target Area Boxes ($8611, elem=4: x_hi_min, x_hi_max, y_hi_min, y_hi_max -> $CF86-$CF89)
    areas: list[dict[str, int]] = []
    for area_id in range(67):
        a = 0x8611 + 1 + area_id * 4
        areas.append({
            "id": area_id,
            "x_hi_min": rd(a),
            "x_hi_max": rd(a + 1),
            "y_hi_min": rd(a + 2),
            "y_hi_max": rd(a + 3),
        })

    # 4. SAM Names ($8A94, 0..16) & Fighter Full Names ($8876, 0..14)
    sam_names = [""] + [_read_br_str(br_body, rd16(0x8A94 + 1 + i * 2)).strip() for i in range(1, 17)]
    fighter_names = [
        _read_br_str(br_body, rd16(0x8876 + 1 + i * 2)).strip() if rd16(0x8876 + 1 + i * 2) >= BR_BASE else ""
        for i in range(15)
    ]

    # 5. Air-to-Air Target Heavy Aircraft IDs ($8752, 5 regions x 4 air-air mission types 0..3)
    air_to_air_targets = [
        [rd(0x8752 + 1 + reg * 4 + mt) for mt in range(4)]
        for reg in range(5)
    ]

    # 6. Defense & Interceptor Profiles ($8767 elem=6, $89DF elem=4; 5 regions x 9 tension*3+quality)
    defense_profiles: list[list[dict[str, Any]]] = []
    for reg in range(5):
        reg_rows = []
        for tq in range(9):
            a = 0x8767 + 1 + reg * 54 + tq * 6
            # Verified br.asm:$898A-$89C4: byte 0 selects "doppler" (0) vs "pulse" (!= 0) radar type!
            radar_type = "pulse" if rd(a) != 0 else "doppler"
            fighter_id = rd(a + 1)
            fighter_skill = rd(a + 2)
            aew_id = rd(a + 3)
            s_addr = 0x89DF + 1 + reg * 36 + tq * 4
            sam_ids = [rd(s_addr + k) for k in range(4)]
            unique_sam_names: list[str] = []
            for sid in sam_ids:
                sname = sam_names[sid] if 0 <= sid < len(sam_names) else ""
                if sname and sname not in unique_sam_names:
                    unique_sam_names.append(sname)
            reg_rows.append({
                "tension": tq // 3,
                "enemy_quality": tq % 3,
                "radar_type": radar_type,
                "has_radar_net": rd(a) != 0,
                "fighter_id": fighter_id,
                "fighter_name": fighter_names[fighter_id] if fighter_id < len(fighter_names) else "",
                "fighter_skill": fighter_skill,
                "aew_id": aew_id,
                "has_aew": aew_id == 3,
                "sam_system_ids": sam_ids,
                "sam_system_names": unique_sam_names,
            })
        defense_profiles.append(reg_rows)

    # 7. Map every mission ID (1..138) to its exact (region, mission_type) via $5FB6 (row_stride=46)
    mid_to_meta: dict[int, tuple[int, int]] = {}
    for reg in range(5):
        for mt in range(23):
            a = 0x5FB6 + 1 + reg * 46 + mt * 2
            start_id = rd(a)
            cnt = rd(a + 1)
            for mid in range(start_id, start_id + cnt):
                mid_to_meta[mid] = (reg, mt)

    # 8. All 138 Handcrafted Missions ($609D, elem=7)
    missions: list[dict[str, Any]] = []
    for mid in range(1, 139):
        a = 0x609D + 1 + mid * 7
        desc_ptr = rd16(a)
        target_desc = _read_br_str(br_body, desc_ptr)
        target_entity_id = rd(a + 2)  # $CF32: 1..3 = air entity slot, >=4 = ground target slot (id - 4)
        min_fuel = rd(a + 3)          # $CFBD: 100-lb units (x100 lbs)
        area_id = rd(a + 4)           # $8611 index
        takeoff_base_id = rd(a + 5)   # $8399 index (1..25)
        landing_base_id = rd(a + 6)   # $8399 index (1..25)

        reg, mt = mid_to_meta.get(mid, (1, 10))
        mtype = mission_types[mt]
        # Exact C64 ST_PRINT_MISSION_BRIEF ($34C0-$34D8): direct concatenation of prefix + target_desc + suffix
        # (e.g. mt=14 prefix="A" + target_desc="n Iranian..." -> "An Iranian...", target_desc=" Libyan..." -> "A Libyan...")
        pre = mtype["prefix"]
        suf = mtype["suffix"]
        full_briefing = f"{pre}{target_desc}{suf}".strip()

        area_box = areas[area_id] if 0 <= area_id < len(areas) else areas[0]
        missions.append({
            "id": mid,
            "region": reg,
            "mission_type": mt,
            "tension_mask": mtype["tension_masks_by_region"][reg],
            "target_desc": target_desc.strip(),
            "full_briefing": full_briefing,
            "target_entity_id": target_entity_id,
            "target_slot": (target_entity_id - 4) if target_entity_id >= 4 else -1,
            "min_fuel": min_fuel,
            "area_id": area_id,
            "area_box": area_box,
            "takeoff_base_id": takeoff_base_id,
            "landing_base_id": landing_base_id,
            "night_eligible": mtype["night_eligible"],
            "is_air_to_air": mtype["is_air_to_air"],
            "is_recon": mtype["is_recon"],
            "default_bays": mtype["default_bays_by_region"][reg],
        })

    return {
        "mission_types": mission_types,
        "airbases": airbases,
        "sam_names": sam_names,
        "air_to_air_targets": air_to_air_targets,
        "defense_profiles": defense_profiles,
        "missions": missions,
    }


def _read_ng_str(ng_body: bytes, addr: int) -> str:
    """Decode a MicroProse debriefing string from `ng` ($A000+)."""
    off = addr - NG_BASE
    if off < 0 or off >= len(ng_body):
        return ""
    if ng_body[off] in (1, 2, 3):
        off += 1
    out: list[str] = []
    while off < len(ng_body) and ng_body[off] != 0:
        b = ng_body[off] & 0x7F
        if b == 0x2B:
            b = 0x2D
        if b == 0x0D:
            out.append("\n")
        elif 32 <= b < 127:
            out.append(chr(b))
        off += 1
    return "".join(out).strip()


def decode_ng_debrief(ng_body: bytes) -> dict[str, Any]:
    """Decode per-theater rescue/POW zone rectangles (`$B9B8-$BB10`) and all authentic C64 debriefing text from `ng`."""

    def rd(addr: int) -> int:
        return ng_body[addr - NG_BASE]

    def rd16(addr: int) -> int:
        return rd(addr) | (rd(addr + 1) << 8)

    # 1. Exact per-theater landing-zone classification rectangles (NG_CLASSIFY_LANDING_ZONE $BABC, D_BB07)
    landing_zones: list[list[dict[str, int]]] = []
    for reg in range(5):
        ptr = rd16(0xBB07 + reg * 2)
        rects: list[dict[str, int]] = []
        p = ptr
        while rd(p) != 0:
            rects.append({
                "x_hi_min": rd(p),
                "x_hi_max": rd(p + 1),
                "y_hi_min": rd(p + 2),
                "y_hi_max": rd(p + 3),
                "outcome_code": rd(p + 4),
            })
            p += 5
        landing_zones.append(rects)

    # 2. Death cause strings (D_BC7E, pilotStatus 1..5)
    death_causes: dict[str, str] = {}
    for st in range(1, 6):
        death_causes[str(st)] = _read_ng_str(ng_body, rd16(0xBC7E + st * 2))

    # 3. Medal citations ($AE3F..$AF67) & Rank promotion citations ($AFEF..$B0AD)
    medal_citations = [_read_ng_str(ng_body, a) for a in (0xAE3F, 0xAE86, 0xAEC4, 0xAF0E, 0xAF67)]
    rank_unchanged = _read_ng_str(ng_body, 0xAFEF)
    rank_promotions = [_read_ng_str(ng_body, a) for a in (0xB00F, 0xB033, 0xB04E, 0xB067, 0xB08D, 0xB0AD)]

    # 4. Press debriefing narrative templates ($A97F..$ADB7)
    press_phrases = {
        "training_real_prefix": _read_ng_str(ng_body, 0xA97F),
        "training_would_be_dead": _read_ng_str(ng_body, 0xA9A2),
        "mission_success": _read_ng_str(ng_body, 0xA9B7),
        "mission_failed": _read_ng_str(ng_body, 0xA9D4),
        "kia_success": _read_ng_str(ng_body, 0xA9F8),
        "kia_failed": _read_ng_str(ng_body, 0xAA30),
        "pow_prefix": _read_ng_str(ng_body, 0xAA4C),
        "pow_suffix": _read_ng_str(ng_body, 0xAA7C),
        "eject_success": _read_ng_str(ng_body, 0xAA98),
        "eject_failed": _read_ng_str(ng_body, 0xAAE0),
        "landed_failed": _read_ng_str(ng_body, 0xAB1A),
        "landed_success": _read_ng_str(ng_body, 0xAB5B),
        "one_air_kill": _read_ng_str(ng_body, 0xABBC),
        "multi_air_kills": _read_ng_str(ng_body, 0xABDD),
        "ace_prefix": _read_ng_str(ng_body, 0xABFD),
        "ace_suffix": _read_ng_str(ng_body, 0xAC27),
        "ground_war_prefix": _read_ng_str(ng_body, 0xACBA),
        "ground_war_multi_suffix": _read_ng_str(ng_body, 0xACF5),
        "ground_war_one_suffix": _read_ng_str(ng_body, 0xAD12),
        "ground_cold_one": _read_ng_str(ng_body, 0xAD2D),
        "ground_cold_multi": _read_ng_str(ng_body, 0xADB7),
    }

    # 5. Officers' Club dialogue pools (verified ng.asm:$A6A8: Celebration 5 entries $B23B..$B43D, Routine 10 entries $B4D5..$B83A)
    club_general = _read_ng_str(ng_body, 0xB121)
    club_retire_99 = _read_ng_str(ng_body, 0xB1AD)
    club_celebration = [
        _read_ng_str(ng_body, a) for a in (0xB23B, 0xB2B0, 0xB33F, 0xB3AE, 0xB43D)
    ]
    club_routine = [
        _read_ng_str(ng_body, a) for a in (0xB4D5, 0xB51B, 0xB581, 0xB5E1, 0xB63E, 0xB6AF, 0xB709, 0xB76C, 0xB7CC, 0xB83A)
    ]
    club_somber = [_read_ng_str(ng_body, rd16(0xB89B + i * 2)) for i in range(7)]

    return {
        "landing_zones_by_region": landing_zones,
        "death_causes": death_causes,
        "medal_citations": medal_citations,
        "rank_unchanged": rank_unchanged,
        "rank_promotions": rank_promotions,
        "press_phrases": press_phrases,
        "officers_club": {
            "general": club_general,
            "retire_99": club_retire_99,
            "celebration": club_celebration,
            "routine": club_routine,
            "somber": club_somber,
        },
    }


def main(argv: list[str] | None = None) -> int:
    parser = argparse.ArgumentParser(
        description="Extract weapons, enemy stats, mission configs, 138 `br` missions, and `ng` debriefing data."
    )
    parser.add_argument("--extract-dir", default="data/extract", help="Path to data/extract/")
    parser.add_argument("--list", action="store_true", help="Print decoded summary")
    parser.add_argument("--all", action="store_true", help="Export JSON files to --out")
    parser.add_argument("--out", default="build/world", help="Output directory")
    args = parser.parse_args(argv)

    extract_dir = Path(args.extract_dir)
    in_body = (extract_dir / "in").read_bytes()[2:]
    br_body = (extract_dir / "br").read_bytes()[2:]
    ng_body = (extract_dir / "ng").read_bytes()[2:]
    weapons = decode_weapons(in_body)
    enemies = decode_enemies(in_body, extract_dir)
    configs = decode_mission_configs(in_body)
    br_missions = decode_br_missions(br_body)
    ng_debrief = decode_ng_debrief(ng_body)

    if args.list or not args.all:
        print("18 Weapons (`in` $4048, stride 25):")
        for w in weapons:
            print(
                f"  [{w['id']:2d}] {w['full_name']:<20s} ({w['hud_name']:<10s})  "
                f"x{w['ammo_per_bay']}  {w['category']:<20s}  "
                f"armor=${w['armor_hit_mask_CF6D']:02X}  alt={w['min_release_alt_CF5C']:4d}..{w['max_release_alt_CF64']:4d}"
            )
        print("\nFriendly Airspace Boxes (`in` $3DE2 -> $F0D5-$F0E5):")
        for th in configs["theater_configs"]:
            print(f"  [{th['index']}] {th['name']:<42s}: {len(th['friendly_airspace_boxes'])} box(es) {th['friendly_airspace_boxes']}")
        print(f"\nHandcrafted `br` Missions: {len(br_missions['missions'])} missions, {len(br_missions['airbases'])} airbases")
        for r in range(5):
            cnt = sum(1 for m in br_missions["missions"] if m["region"] == r)
            print(f"  Region {r} ({THEATER_NAMES[r]}): {cnt} missions")
        print(f"\nDebrief `ng`: {sum(len(z) for z in ng_debrief['landing_zones_by_region'])} landing-zone rects, {len(ng_debrief['death_causes'])} death causes")
        if not args.all:
            return 0

    out_dir = Path(args.out)
    out_dir.mkdir(parents=True, exist_ok=True)
    (out_dir / "weapons.json").write_text(json.dumps(weapons, indent=2) + "\n", encoding="utf-8")
    (out_dir / "enemies.json").write_text(json.dumps(enemies, indent=2) + "\n", encoding="utf-8")
    (out_dir / "mission_configs.json").write_text(json.dumps(configs, indent=2) + "\n", encoding="utf-8")
    (out_dir / "missions.json").write_text(json.dumps(br_missions, indent=2) + "\n", encoding="utf-8")
    (out_dir / "debrief_data.json").write_text(json.dumps(ng_debrief, indent=2) + "\n", encoding="utf-8")
    print(f"Wrote weapons.json, enemies.json, mission_configs.json, missions.json, and debrief_data.json into {out_dir}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
