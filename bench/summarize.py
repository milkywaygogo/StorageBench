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
        # Total latency (submit + complete). Completion latency alone reads 0 on file systems
        # that finish each request synchronously inside the submit call (e.g. the BeeGFS client).
        mean = s["lat_ns"]["mean"] / 1e6
        clat = s.get("clat_ns", {})
        sync = clat.get("mean", 0) < 0.05 * s["lat_ns"]["mean"]   # percentiles are of completion latency only
        p99 = float("nan") if sync else clat.get("percentile", {}).get("99.000000", 0) / 1e6
        out.append((path.stem, side, s["bw_bytes"] / 2**20, s["iops"], mean, p99))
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
        try:
            rows = row(f)
        except (ValueError, KeyError, IndexError):
            print(f"| {f.stem} | - | failed: no fio JSON | | | |")
            continue
        for name, side, bw, iops, mean, p99 in rows:
            print(f"| {name} | {side} | {bw:,.0f} | {iops:,.0f} | {mean:.2f} | {'n/a' if p99 != p99 else f'{p99:.2f}'} |")
