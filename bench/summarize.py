#!/usr/bin/env python3
"""Summarise fio JSON results as a markdown table.   usage: summarize.py <results-dir> [...]"""
import json, sys, pathlib

def row(path):
    try:
        d = json.loads(path.read_text())
    except Exception as e:                      # fio prints warnings before the JSON sometimes
        t = path.read_text(); d = json.loads(t[t.index("{"):])
    j = d["jobs"][0]
    out = []
    for side in ("read", "write"):
        s = j[side]
        if s["io_bytes"] == 0:
            continue
        lat = s.get("clat_ns") or s.get("lat_ns")
        p99 = lat.get("percentile", {}).get("99.000000", 0) / 1e6
        out.append((path.stem, side, s["bw_bytes"] / 2**20, s["iops"], lat["mean"] / 1e6, p99))
    return out

for d in sys.argv[1:]:
    d = pathlib.Path(d)
    files = sorted(d.glob("*.json"), key=lambda p: p.stat().st_mtime)
    if not files:
        continue
    print(f"\n### {d}\n")
    print("| test | op | MiB/s | IOPS | mean lat (ms) | p99 lat (ms) |")
    print("|---|---|---:|---:|---:|---:|")
    for f in files:
        for name, side, bw, iops, mean, p99 in row(f):
            print(f"| {name} | {side} | {bw:,.0f} | {iops:,.0f} | {mean:.2f} | {p99:.2f} |")
