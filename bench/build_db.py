#!/usr/bin/env -S uv run --script
# /// script
# requires-python = ">=3.10"
# dependencies = ["duckdb"]
# ///
"""Collect every benchmark result file into one DuckDB database.

    uv run bench/build_db.py            # writes bench/results.duckdb

The database is rebuilt from scratch on every run, so it always matches the files:
  bench/results/**/**.json      fio output            -> table fio_results
  softroce/results/*/*.txt      perftest / iperf3     -> table rdma_results
  one row per result directory                        -> table runs
"""
import json
import pathlib
import re
import sys

import duckdb

HERE = pathlib.Path(__file__).resolve().parent
FIO_ROOT = HERE / "results"
RDMA_ROOT = HERE.parent / "softroce" / "results"
DB = pathlib.Path(sys.argv[1]) if len(sys.argv) > 1 else HERE / "results.duckdb"


def load_json(path):
    text = path.read_text()
    return json.loads(text[text.index("{"):])  # fio may print warnings before the JSON


def pct(lat, p):
    return lat.get("percentile", {}).get(p, None)


def ms(ns):
    return None if ns is None else ns / 1e6


def fio_rows():
    runs, rows = {}, []
    for path in sorted(FIO_ROOT.rglob("*.json")):
        rel = path.relative_to(FIO_ROOT)
        parts = [p for p in rel.parts[:-1] if p != "fio"]
        run_id = "/".join(parts)
        system = parts[0]
        node = parts[1] if len(parts) > 1 else "control-1"
        try:
            data = load_json(path)
            job = data["jobs"][0]
        except (ValueError, KeyError, IndexError):   # fio died before writing JSON
            print(f"skipped (no fio JSON): {path.relative_to(HERE.parent)}", file=sys.stderr)
            continue
        opts = {**data.get("global options", {}), **job.get("job options", {})}
        test = path.stem
        scope = None
        m = re.match(r"(one|all)-(.*)", test)  # raw-disk baseline: one disk or all eight
        if m:
            scope, test = {"one": "one disk", "all": "eight disks"}[m.group(1)], m.group(2)
        test = re.sub(r"^\d+-", "", test)       # drop the ordering prefix
        params = path.parent.parent / "params.txt"
        runs.setdefault(run_id, dict(
            run_id=run_id, kind="fio", system=system, node=node,
            started_at_epoch=data.get("timestamp"), fio_version=data.get("fio version"),
            target=opts.get("directory") or opts.get("filename"),
            params=params.read_text() if params.exists() else None,
            # A NOTE.md in the run folder marks a run that failed and must not be compared.
            valid=not (path.parent.parent / "NOTE.md").exists() and not (path.parent / "NOTE.md").exists(),
        ))
        runs[run_id]["started_at_epoch"] = min(runs[run_id]["started_at_epoch"], data.get("timestamp"))
        for op in ("read", "write"):
            s = job[op]
            if not s["io_bytes"]:
                continue
            lat = s.get("clat_ns") or {}
            total = s.get("lat_ns") or {}
            # Completed inside the submit call: completion latency (and its percentiles) is meaningless.
            sync = lat.get("mean", 0) < 0.05 * total.get("mean", 1)
            rows.append(dict(
                run_id=run_id, system=system, node=node, scope=scope, test=test, op=op,
                rw=opts.get("rw"), block_size=opts.get("bs"),
                iodepth=int(opts.get("iodepth", 1)), numjobs=len(data["jobs"]) if scope == "eight disks" else int(opts.get("numjobs", 1)),
                runtime_s=s["runtime"] / 1000, io_bytes=s["io_bytes"], total_ios=s["total_ios"],
                mib_per_s=s["bw_bytes"] / 2**20, iops=s["iops"],
                lat_mean_ms=ms(total.get("mean")),
                lat_p50_ms=None if sync else ms(pct(lat, "50.000000")),
                lat_p95_ms=None if sync else ms(pct(lat, "95.000000")),
                lat_p99_ms=None if sync else ms(pct(lat, "99.000000")),
                lat_p999_ms=None if sync else ms(pct(lat, "99.900000")),
                lat_max_ms=ms(total.get("max")), completes_synchronously=sync, fio_error=job.get("error", 0),
                source_file=str(path.relative_to(HERE.parent)),
            ))
    return list(runs.values()), rows


def rdma_rows():
    runs, rows = [], []
    if not RDMA_ROOT.exists():
        return runs, rows
    for d in sorted(p for p in RDMA_ROOT.iterdir() if p.is_dir()):
        stamp, _, mode = d.name.rpartition("-")
        run_id = f"softroce/{d.name}"
        runs.append(dict(run_id=run_id, kind="rdma", system="softroce", node="control-1",
                         started_at_epoch=None, fio_version=None,
                         target="loopback" if mode == "loopback" else "control-1 -> storage-1",
                         params=f"timestamp {stamp}, mode {mode}", valid=True))
        for path in sorted(d.glob("*.txt")):
            text = path.read_text()
            base = dict(run_id=run_id, mode=mode, test=path.stem, tool=None, msg_bytes=None,
                        connections=None, rdma_mtu=None, gbit_per_s=None, msgs_per_s=None,
                        lat_avg_usec=None, ops_per_s=None,
                        source_file=str(path.relative_to(HERE.parent)))
            if path.stem == "tcp":
                m = re.search(r"([\d.]+) Gbits/sec\s+receiver", text)
                if m:
                    rows.append({**base, "tool": "iperf3", "connections": 1, "gbit_per_s": float(m.group(1))})
                continue
            line = [l.split() for l in text.splitlines() if re.match(r"^\s*\d+\s+\d+\s", l)]
            if not line:
                continue
            f = line[-1]
            qps = re.search(r"Number of qps\s*:\s*(\d+)", text)
            mtu = re.search(r"Mtu\s*:\s*(\d+)", text)
            base.update(msg_bytes=int(f[0]), connections=int(qps.group(1)) if qps else None,
                        rdma_mtu=int(mtu.group(1)) if mtu else None)
            kind = path.stem.split("_")[0]
            if "_lat_" in path.stem:   # bytes iterations t_avg[usec] tps
                rows.append({**base, "tool": f"ib_{kind}_lat", "lat_avg_usec": float(f[2]), "ops_per_s": float(f[3])})
            else:                       # bytes iterations peak avg[Gb/s] msgrate[Mpps]
                rows.append({**base, "tool": f"ib_{kind}_bw", "gbit_per_s": float(f[3]), "msgs_per_s": float(f[4]) * 1e6})
    return runs, rows


def insert(con, table, rows):
    if not rows:
        return
    cols = list(rows[0])
    con.executemany(f"INSERT INTO {table} ({', '.join(cols)}) VALUES ({', '.join('?' * len(cols))})",
                    [[r[c] for c in cols] for r in rows])


def main():
    DB.unlink(missing_ok=True)
    con = duckdb.connect(str(DB))
    con.execute("""
        CREATE TABLE runs (
            run_id VARCHAR PRIMARY KEY, kind VARCHAR, system VARCHAR, node VARCHAR,
            started_at_epoch BIGINT, fio_version VARCHAR, target VARCHAR, params VARCHAR, valid BOOLEAN);
        CREATE TABLE fio_results (
            run_id VARCHAR, system VARCHAR, node VARCHAR, scope VARCHAR, test VARCHAR, op VARCHAR,
            rw VARCHAR, block_size VARCHAR, iodepth INTEGER, numjobs INTEGER,
            runtime_s DOUBLE, io_bytes BIGINT, total_ios BIGINT, mib_per_s DOUBLE, iops DOUBLE,
            lat_mean_ms DOUBLE, lat_p50_ms DOUBLE, lat_p95_ms DOUBLE, lat_p99_ms DOUBLE,
            lat_p999_ms DOUBLE, lat_max_ms DOUBLE, completes_synchronously BOOLEAN, fio_error INTEGER,
            source_file VARCHAR);
        CREATE TABLE rdma_results (
            run_id VARCHAR, mode VARCHAR, test VARCHAR, tool VARCHAR, msg_bytes BIGINT,
            connections INTEGER, rdma_mtu INTEGER, gbit_per_s DOUBLE, msgs_per_s DOUBLE,
            lat_avg_usec DOUBLE, ops_per_s DOUBLE, source_file VARCHAR);
        CREATE VIEW fio_summary AS
            SELECT system, node, scope, test, op, round(mib_per_s) AS mib_per_s, round(iops) AS iops,
                   round(lat_mean_ms, 2) AS lat_mean_ms, round(lat_p99_ms, 2) AS lat_p99_ms
            FROM fio_results WHERE run_id IN (SELECT run_id FROM runs WHERE valid)
            ORDER BY system, node, scope, test, op;
        COMMENT ON TABLE runs IS 'One row per result directory';
        COMMENT ON TABLE fio_results IS 'One row per fio test and direction (read/write)';
        COMMENT ON TABLE rdma_results IS 'Soft-RoCE perftest and iperf3 results';
    """)
    fio_runs, fio = fio_rows()
    rdma_runs, rdma = rdma_rows()
    insert(con, "runs", fio_runs + rdma_runs)
    insert(con, "fio_results", fio)
    insert(con, "rdma_results", rdma)
    con.close()
    print(f"{DB}: {len(fio_runs) + len(rdma_runs)} runs, {len(fio)} fio rows, {len(rdma)} rdma rows")


if __name__ == "__main__":
    main()
