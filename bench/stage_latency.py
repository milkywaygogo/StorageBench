#!/usr/bin/env python3
"""Average 3FS storage-service stage latencies over the time window of each fio test.

    python3 bench/stage_latency.py bench/results/<label> bench/logs/stages/<label>

Inputs: the fio JSON files of one run (their timestamp is the end of the test) and the latency
lines that playbooks/3fs-stages.yml fetched from every storage node. Writes storage-stages.md
into the run folder. Means are weighted by operation count and taken over all storage nodes.
"""
import collections
import datetime
import json
import pathlib
import re
import sys

run, logs = pathlib.Path(sys.argv[1]), pathlib.Path(sys.argv[2])
UNIT = {"ns": 1e-6, "us": 1e-3, "ms": 1.0, "s": 1e3}
LINE = re.compile(r"^(\S+) storage\.(\S+)\.succ_latency: count:(\d+) mean:([\d.]+) (ns|us|ms|s)\b")
# Stages worth showing, in the order a request passes through them.
STAGES = ["req_write", "reliable_update", "do_update", "engine_update", "reliable_forward",
          "do_commit", "engine_commit", "req_read", "aio_enqueue", "wait_aio", "wait_post"]

samples = []  # (epoch, stage, count, mean_ms)
for f in sorted(logs.glob("*.txt")):
    for line in f.open():
        m = LINE.match(line)
        if m:
            t = datetime.datetime.fromisoformat(m.group(1)[:26] + "+00:00").timestamp()
            samples.append((t, m.group(2), int(m.group(3)), float(m.group(4)) * UNIT[m.group(5)]))

out = [f"# Storage-service stage latency per fio test: {run.name}", "",
       "Mean milliseconds per operation inside the storage services (all nodes, weighted by count),",
       "and operations per second summed over the nodes. A write passes through `req_write` on the",
       "head of its chain only; `do_update`/`engine_*` run once per replica.", ""]
for path in sorted((run / "fio").glob("*.json")):
    text = path.read_text()
    try:
        data = json.loads(text[text.index("{"):])
        job = data["jobs"][0]
    except (ValueError, KeyError, IndexError):
        continue
    secs = max(job["read"]["runtime"], job["write"]["runtime"]) / 1000 or 1
    end = data["timestamp"]
    lo, hi = end - secs + 2, end - 2          # trim ramp-up and the last partial second
    agg = collections.defaultdict(lambda: [0, 0.0])
    for t, stage, count, mean in samples:
        if lo <= t <= hi:
            agg[stage][0] += count
            agg[stage][1] += count * mean
    rows = [(s, agg[s]) for s in STAGES if agg[s][0]] + \
           sorted((s, v) for s, v in agg.items() if s not in STAGES and v[0])
    if not rows:
        continue
    out += [f"### {path.stem}", "", "| stage | ops/s | mean ms |", "|---|---:|---:|"]
    out += [f"| {s} | {c / max(hi - lo, 1):,.0f} | {total / c:.3f} |" for s, (c, total) in rows]
    out.append("")
(run / "storage-stages.md").write_text("\n".join(out))
print(f"wrote {run / 'storage-stages.md'}: {len(samples)} samples")
