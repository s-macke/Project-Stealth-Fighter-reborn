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
    "500 lbs Fuel Tank",
)

AIRCRAFT_STAT_NAMES = (
    "(none)",
    "An-72 Coaler",
    "Tu-95 Bear",
    "Il-76 Mainstay",
    "An-12 / Transport",
    "Tu-26 Backfire",
    "MiG-21 Fishbed",
    "MiG-23 Flogger",
    "MiG-25 Foxbat",
    "MiG-29 Fulcrum",
    "MiG-31 Foxhound",
    "Su-24 Fencer",
    "Su-27 Flanker",
    "Yak-38 Forger",
    "F-14 / Special",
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
    aircraft = []
    for i in range(15):
        rec = list(_rd(in_body, IN_BASE, 0x4393 + i * 6, 6))
        aircraft.append({
            "id": i,
            "label_hint": AIRCRAFT_STAT_NAMES[i] if i < len(AIRCRAFT_STAT_NAMES) else f"ac_{i}",
            "raw_6bytes": rec,
            "is_fighter_flag": bool(rec[0]),
            "speed_class": rec[1],
            "agility_class": rec[2],
            "perf_bytes": rec[3:6],
        })

    sams = []
    for i in range(9):
        rec = list(_rd(in_body, IN_BASE, 0x43FB + i * 5, 5))
        sams.append({
            "id": i,
            "raw_5bytes": rec,
            "radar_type": rec[0],
            "max_range": rec[1],
            "min_alt_or_ceiling": rec[2],
            "missile_speed_or_power": rec[3],
            "guidance_flags": rec[4],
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
            "theater_extra_8bytes": extra_8b,
        })

    return {
        "landing_modes": landing_modes,
        "tension_quality_matrix": threat_matrix,
        "theater_configs": theaters,
    }


def main(argv: list[str] | None = None) -> int:
    parser = argparse.ArgumentParser(
        description="Extract weapons, enemy stats, and theater mission configs from `in` and `ai0`-`ai3`."
    )
    parser.add_argument("--extract-dir", default="data/extract", help="Path to data/extract/")
    parser.add_argument("--list", action="store_true", help="Print decoded summary")
    parser.add_argument("--all", action="store_true", help="Export JSON files to --out")
    parser.add_argument("--out", default="build/world", help="Output directory")
    args = parser.parse_args(argv)

    extract_dir = Path(args.extract_dir)
    in_body = (extract_dir / "in").read_bytes()[2:]
    weapons = decode_weapons(in_body)
    enemies = decode_enemies(in_body, extract_dir)
    configs = decode_mission_configs(in_body)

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
        if not args.all:
            return 0

    out_dir = Path(args.out)
    out_dir.mkdir(parents=True, exist_ok=True)
    (out_dir / "weapons.json").write_text(json.dumps(weapons, indent=2) + "\n", encoding="utf-8")
    (out_dir / "enemies.json").write_text(json.dumps(enemies, indent=2) + "\n", encoding="utf-8")
    (out_dir / "mission_configs.json").write_text(json.dumps(configs, indent=2) + "\n", encoding="utf-8")
    print(f"Wrote weapons.json, enemies.json, and mission_configs.json into {out_dir}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
