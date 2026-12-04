# File system benchmarks: how to reproduce

Everything here is driven by Ansible playbooks in `../ansible`, run from the control
node (172.21.0.4). Results are plain files under `results/`, and `build_db.py` collects
them into one DuckDB database, `results.duckdb`.

## Cluster

| Node | Role | Hardware |
|---|---|---|
| control-1 (172.21.0.4) | Ansible, Ceph monitor and manager, benchmark client | 128 cores, 440 GB RAM |
| storage-1..3 (172.21.0.5-7) | Storage | 128 cores, 440 GB RAM, 8 x 894 GB NVMe-class data disks each |

All nodes: Ubuntu 26.04, kernel 7.0, one Azure subnet. Node list: `../ansible/inventory/hosts.yml`.
Shared settings: `../ansible/inventory/group_vars/all.yml`.

## Reproduce from scratch

Run every `ansible-playbook` command from `../ansible`.

```bash
cd /home/milkyway/src/storage/ansible
```

### 1. Check the nodes are reachable

```bash
ansible all -m ping
```

### 2. Common base (once)

Installs fio, Podman, LVM tools and host name entries on all nodes. Touches no data disks.

```bash
ansible-playbook playbooks/fs-common.yml
```

### 3. Raw-disk baseline (optional, about 10 minutes)

Measures the data disks directly, to give file system results a ceiling. It writes to the
disks, so it refuses to run unless they are completely empty and you pass the flag.
Run it before deploying a file system, never while one is deployed.

```bash
ansible-playbook playbooks/disk-baseline.yml -e allow_write=true
```

Results: `results/baseline-disk/<node>/`.

### 4. CephFS

Deploy (about 6 minutes): Ceph 20.2.0 through cephadm, one OSD per data disk (24 in total),
three copies of all data, CephFS mounted on the control node at `/fsbench/cephfs`.

```bash
ansible-playbook playbooks/ceph-deploy.yml
```

Benchmark (about 5 minutes):

```bash
ansible-playbook playbooks/bench-fio.yml -e bench_label=cephfs -e bench_dir=/fsbench/cephfs/bench
```

Remove the cluster and wipe its disks, so the next file system can use them:

```bash
ansible-playbook playbooks/ceph-teardown.yml -e confirm=yes
```

Results: `results/cephfs/` (`summary.md`, `params.txt`, `cluster-info.txt`, `fio/*.json`).

### 5. Rebuild the database

```bash
cd /home/milkyway/src/storage && uv run bench/build_db.py
```

This deletes and recreates `bench/results.duckdb` from the result files, so the database
always matches what is on disk. `uv` fetches DuckDB on first use.

## The benchmark suite

`playbooks/bench-fio.yml` runs the same nine fio tests against any directory. All use
direct I/O (no client page cache) with the `libaio` engine.

| Test | What it does |
|---|---|
| seq-write-1M | 8 jobs each write a 4 GiB file in 1 MiB blocks, queue depth 16. Runs once, not timed |
| seq-read-1M | Read those files sequentially for 30 s |
| rand-write-4k | Random 4 KiB writes, 8 jobs, queue depth 32, 30 s |
| rand-read-4k | Random 4 KiB reads, same shape |
| mixed-70r30w-4k | 70% reads, 30% writes, same shape |
| rand-write-4k-qd1 | One job, one request at a time: per-operation write latency |
| rand-read-4k-qd1 | One job, one request at a time: per-operation read latency |
| smallfile-create | 8 jobs each create 5,000 files of 4 KiB. IOPS means files per second |
| smallfile-read | Read those 40,000 files |

Options: `-e bench_runtime=60 -e bench_file_gb=4 -e bench_jobs=8`. The exact arguments of
each run are saved in `results/<label>/params.txt`.

To benchmark another file system, mount it under `/fsbench/<name>` and run the same
playbook with a new `bench_label` and `bench_dir`.

## The database

`results.duckdb` has three tables and one view:

| Name | Contents |
|---|---|
| `runs` | One row per result directory: system, node, target, fio version, parameters |
| `fio_results` | One row per fio test and direction: throughput, IOPS, latency mean and percentiles, block size, queue depth, jobs, source file |
| `rdma_results` | Soft-RoCE network tests (perftest and iperf3) from `../softroce/results/` |
| `fio_summary` (view) | Rounded headline columns of `fio_results` |

Example queries (with the DuckDB CLI, or `uv run --with duckdb python`):

```sql
-- CephFS headline numbers
SELECT test, op, mib_per_s, iops, lat_mean_ms, lat_p99_ms
FROM fio_summary WHERE system = 'cephfs' ORDER BY test, op;

-- File system against the raw disks of one node
SELECT f.test, f.op, round(f.iops) AS cephfs_iops, round(b.iops) AS eight_disks_iops
FROM fio_results f
JOIN fio_results b USING (test, op)
WHERE f.system = 'cephfs' AND b.system = 'baseline-disk'
  AND b.node = 'storage-1' AND b.scope = 'eight disks';

-- Network: Soft-RoCE loopback against between nodes
SELECT mode, test, tool, connections, gbit_per_s, lat_avg_usec
FROM rdma_results ORDER BY test, mode;
```

From Python:

```python
import duckdb
con = duckdb.connect("bench/results.duckdb", read_only=True)
print(con.sql("SELECT * FROM fio_summary WHERE system = 'cephfs'"))
```

## What is and is not in the database

- In: the raw-disk baseline (3 nodes), the CephFS run, and the saved Soft-RoCE runs.
- Not in: the cross-node jumbo-frame experiments (MTU 3900). Those were run by hand and
  only recorded in `../softroce/README.md`.

## Caveats

- Each test ran once; there are no repeat runs yet, so small differences are not meaningful.
- All load comes from one client. Results are what one client can get, not cluster capacity.
- The sequential write test only lasts as long as it takes to write 32 GiB (about 6 s on CephFS).
- `ceph-teardown.yml` has cleanly removed a cluster that had no OSDs yet; it has not yet
  been run against a full cluster.
