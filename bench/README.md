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

The whole CephFS matrix (default and tuned profile, 8 and 64 jobs, about 30 minutes) is one
script. It expects no file system to be deployed, and leaves the tuned cluster running:

```bash
/home/milkyway/src/storage/bench/run_ceph_matrix.sh
```

The tuned profile is `playbooks/vars/ceph-tuned.yml`: two OSDs per disk (48 in total), 1,024
placement groups, the `high_client_ops` scheduler profile and a 16 GiB metadata cache. The
OSD layout is fixed at creation, so switching profile means teardown and redeploy.

### 5. BeeGFS

BeeGFS's client is a kernel module that is built locally and is not signed, so **Secure Boot
must be off on the client node** (check with `mokutil --sb-state`). On Azure that means
stop (deallocate), change the setting, start; local disks are erased by the deallocation.

Deploy (about 3 minutes): BeeGFS 8.4 over TCP, management service on the control node, a
metadata service and one XFS storage target per data disk on each storage node (24 targets),
no mirroring, client mounted at `/fsbench/beegfs`.

```bash
ansible-playbook playbooks/beegfs-deploy.yml
ansible-playbook playbooks/bench-fio.yml -e bench_label=beegfs -e bench_dir=/fsbench/beegfs/bench
ansible-playbook playbooks/bench-fio.yml -e bench_label=beegfs-jobs64 -e bench_dir=/fsbench/beegfs/bench -e bench_jobs=64 -e bench_file_gb=1
```

Tuned profile (more client connections and storage worker threads; settings in
`playbooks/vars/beegfs-tuned.yml`). Re-running the deploy playbook with it reconfigures the
running system in place:

```bash
ansible-playbook playbooks/beegfs-deploy.yml -e @playbooks/vars/beegfs-tuned.yml
ansible-playbook playbooks/bench-fio.yml -e bench_label=beegfs-tuned -e bench_dir=/fsbench/beegfs/bench
ansible-playbook playbooks/bench-fio.yml -e bench_label=beegfs-tuned-jobs64 -e bench_dir=/fsbench/beegfs/bench -e bench_jobs=64 -e bench_file_gb=1
```

Remove it and wipe its disks:

```bash
ansible-playbook playbooks/beegfs-teardown.yml -e confirm=yes
```

Only one file system can be deployed at a time: each one takes all 24 data disks.

### 6. 3FS on Soft-RoCE

3FS needs RDMA. These Azure VMs have none, so it runs over the Soft-RoCE device `rxe0` set up by
`playbooks/base.yml`. Ubuntu 26.04 is too new to build 3FS natively, so it is built and run in
an Ubuntu 22.04 container (Podman, host networking, privileged), from the `3FS` submodule.

Build the image once (long: downloads third-party sources and compiles everything):

```bash
ansible-playbook playbooks/3fs-build.yml
```

Deploy with the tuned profile, benchmark, remove:

```bash
ansible-playbook playbooks/3fs-deploy.yml -e @playbooks/vars/3fs-tuned.yml
ansible-playbook playbooks/bench-fio.yml -e bench_label=3fs-tuned -e bench_dir=/fsbench/3fs/bench
ansible-playbook playbooks/bench-fio.yml -e bench_label=3fs-tuned-jobs64 -e bench_dir=/fsbench/3fs/bench -e bench_jobs=64 -e bench_file_gb=1
ansible-playbook playbooks/3fs-teardown.yml -e confirm=yes
```

Layout: FoundationDB (on one local NVMe disk), mgmtd, meta and the FUSE client on the control
node; a storage service on each storage node with one XFS file system per data disk; 144
storage targets in 48 chains of 3 replicas; mounted at `/fsbench/3fs`. Useful commands on any
node: `sudo 3fs-admin list-nodes`, `sudo 3fs-admin list-chains`, `sudo 3fs-run <command>`.

Use the tuned profile. With 3FS's default settings (one connection per peer, 1 s RPC
timeouts) writes fail under load on Soft-RoCE; the `3fs` and `3fs-jobs64` result folders
record that failure and are marked invalid (`NOTE.md`, and `valid = false` in the database).

### 6b. 3FS over TCP

3FS can run on plain TCP. One script does a whole cycle for a profile (optional build, teardown,
deploy, the fio suite with 8 and 64 jobs, and a breakdown of storage-service latency):

```bash
bench/run_3fs_profile.sh tcp                           # unpatched 3FS, configuration only
bench/run_3fs_profile.sh tcp-inline dev/tcp-inline     # builds the branch first
bench/run_3fs_profile.sh tcp-inline-wide               # same build, wider client
bench/run_3fs_profile.sh tcp-inline-wide-conn8         # plus 8 TCP connections per peer (fastest)
bench/run_3fs_profile.sh tcp-rma dev/tcp-rma           # alternative data path
```

The branches live in the `3FS` submodule. What each one changes, and what was learned, is in
[`../docs/3fs-tcp.md`](../docs/3fs-tcp.md).

### 7. Rebuild the database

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
| smallfile-create | Create 40,000 files of 4 KiB in total, split across the jobs. IOPS means files per second |
| smallfile-read | Read those 40,000 files |

Options: `-e bench_runtime=60 -e bench_file_gb=4 -e bench_jobs=8 -e bench_small_files=40000`. The exact arguments of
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

## Results so far

One client, single runs. Sequential tests in MiB/s, the rest in IOPS (files/s for small files).
"Default" and "tuned" are the profiles described under each system's steps above.

| Test | CephFS default, 8 jobs | CephFS default, 64 jobs | CephFS tuned, 8 jobs | CephFS tuned, 64 jobs | BeeGFS default, 8 jobs | BeeGFS default, 64 jobs | BeeGFS tuned, 8 jobs | BeeGFS tuned, 64 jobs |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| Sequential write, 1 MiB | 4,654 | 5,690 | 5,998 | 6,610 | 2,389 | 5,689 | 2,992 | 8,098 |
| Sequential read, 1 MiB | 9,434 | 9,536 | 10,574 | 10,369 | 4,003 | 7,556 | 3,379 | 10,823 |
| Random write, 4 KiB | 60,740 | 163,362 | 61,058 | 137,733 | 10,998 | 34,912 | 9,534 | 95,972 |
| Random read, 4 KiB | 227,966 | 435,106 | 249,656 | 363,446 | 10,432 | 33,859 | 8,861 | 88,926 |
| Random write, one at a time | 238 | 274 | 264 | 248 | 1,029 | 1,003 | 1,180 | 985 |
| Random read, one at a time | 771 | 733 | 744 | 736 | 993 | 933 | 1,112 | 886 |
| Small-file create | 2,441 | 3,358 | 1,969 | 3,764 | 2,968 | 468 | 485 | 435 |
| Small-file read | 4,377 | 34,453 | 7,688 | 33,698 | 4,035 | 3,066 | 1,830 | 13,732 |

How to read this:

- **Redundancy differs.** CephFS keeps three copies; BeeGFS here keeps one (no mirroring).
  That is why a single CephFS write takes about 4 ms and a BeeGFS one about 1 ms, and it
  favours BeeGFS on every write test.
- **Requests in flight differ at the same job count.** CephFS honours fio's queue depth
  (8 jobs x 32 = 256 requests, 64 jobs = 2,048). The BeeGFS client completes each direct-I/O
  request inside the submit call, so it has one request per job (8 or 64).
- **Ceph tuning made little difference.** Two OSDs per disk, more placement groups and the
  `high_client_ops` scheduler raised sequential throughput by roughly 10-25% but did not
  raise random I/O; at 64 jobs the tuned cluster was about 15% lower, which is near the
  run-to-run spread. The `nowsync` mount option changed nothing: asynchronous create/delete
  is already the default on this kernel.
- **BeeGFS tuning mattered a lot.** Its defaults cap the client at 12 requests in flight per
  server. Raising that and the storage worker threads to 128 took random I/O at 64 jobs from
  about 35,000 to about 90,000 IOPS, still limited by the 64 jobs.
- **Small-file numbers on BeeGFS depend on which metadata server owns the directory.**
  New directories are assigned to a random metadata server. Creates ran at about 1,480/s in a
  directory on storage-3 and about 230/s on storage-1 or storage-2 (single thread). The
  client's network round trip is about 0.5 ms to storage-3 and 1.2 ms to the other two, which
  explains part of the gap but not all of it. The 2,968 files/s in the first run was most
  likely a directory on storage-3. Treat BeeGFS small-file rows as not comparable until the
  suite pins the directory to a metadata server.
- **Run-to-run spread is about 10%.** Two BeeGFS default 64-job runs gave 38,000 and 34,000
  IOPS; two CephFS default 8-job runs gave 253,000 and 228,000 random-read IOPS (the first
  was before the Secure Boot change and a kernel update, and is no longer in the results).
- **Latency:** all summaries use total latency (submit plus completion).
- BeeGFS 8 warns that no licence is installed. It ran without one for these tests; a free
  community licence needs registering the system with the vendor.

### 3FS on Soft-RoCE, tuned profile

| Test | 3FS tuned, 8 jobs | 3FS tuned, 64 jobs | CephFS default, 8 jobs |
|---|---:|---:|---:|
| Sequential write, 1 MiB (MiB/s) | 205 | 212 | 4,654 |
| Sequential read, 1 MiB (MiB/s) | 1,060 | 1,070 | 9,434 |
| Random write, 4 KiB (IOPS) | 482 | 477 | 60,740 |
| Random read, 4 KiB (IOPS) | 11,038 | 10,983 | 227,966 |
| Random write, one at a time (IOPS) | 52 | 50 | 238 |
| Random read, one at a time (IOPS) | 396 | 396 | 771 |
| Small-file create (files/s) | 292 | 334 | 2,441 |
| Small-file read (files/s) | 2,695 | 10,793 | 4,377 |

- Both runs completed with no fio errors and no forwarding failures on the storage nodes.
- Throughput is the same at 8 and 64 jobs, so 3FS is saturated at 8 jobs here. The FUSE
  client's own limits (32 concurrent requests per operation type, 8 per storage server) are a
  likely cap; raising them is untested.
- These measure 3FS on an emulated RDMA network that carries about 1 Gbit/s per connection
  between these nodes. They are not representative of 3FS on real RDMA hardware.

### 3FS over TCP

64 fio jobs. Full table, method and caveats: [`../docs/3fs-tcp.md`](../docs/3fs-tcp.md).

| Test | Soft-RoCE tuned | TCP, unpatched | TCP inline | TCP remote-transfer | TCP inline, wide client | Wide, 8 connections |
|---|---:|---:|---:|---:|---:|---:|
| Sequential write, 1 MiB (MiB/s) | 212 | 169 | 463 | 436 | 998 | 1,696 |
| Sequential read, 1 MiB (MiB/s) | 1,070 | 1,889 | 3,273 | 2,454 | 3,236 | 7,668 |
| Random write, 4 KiB (IOPS) | 477 | 612 | 648 | 516 | 2,720 | 2,670 |
| Random read, 4 KiB (IOPS) | 10,983 | 16,726 | 19,117 | 10,414 | 31,829 | 33,947 |
| Random write, one at a time (IOPS) | 50 | 58 | 66 | 55 | 66 | 67 |
| Random read, one at a time (IOPS) | 396 | 603 | 720 | 420 | 658 | 629 |

- The earlier guess above, that the FUSE client's limits cap 3FS, is confirmed for TCP: widening
  the client is what took sequential write from 463 to 998 MiB/s. It was not retried on Soft-RoCE.
- With 3FS's default of one connection per peer, the client had one TCP stream to each storage
  node. Eight per peer took sequential read from 3,236 to 7,668 MiB/s and sequential write from
  998 to 1,696 MiB/s; the 4 KiB tests did not change.
- A single write still takes about 15 ms on any transport. The storage service's own metrics put
  about 3.2 ms per replica in the chunk engine, and the three replicas run in sequence.

### Same number of copies

The tuned results above are not like for like: BeeGFS stores one copy of the data, CephFS and 3FS
store three. These runs put all three systems on one copy. 64 fio jobs, single runs, no fio errors.

| Test | BeeGFS tuned, 1 copy | CephFS tuned, 1 copy | 3FS TCP, 1 copy | CephFS tuned, 3 copies | 3FS TCP, 3 copies |
|---|---:|---:|---:|---:|---:|
| Results folder | `beegfs-tuned` | `cephfs-tuned-1copy` | `3fs-tcp-inline-wide-conn8-1copy` | `cephfs-tuned` | `3fs-tcp-inline-wide-conn8` |
| Sequential write, 1 MiB (MiB/s) | 8,098 | 6,640 | 4,652 | 6,610 | 1,696 |
| Sequential read, 1 MiB (MiB/s) | 10,823 | 10,684 | 7,226 | 10,369 | 7,668 |
| Random write, 4 KiB (IOPS) | 95,972 | 404,545 | 8,266 | 137,733 | 2,670 |
| Random read, 4 KiB (IOPS) | 88,926 | 594,200 | 33,607 | 363,446 | 33,947 |
| Random write, one at a time (ms) | 1.01 | 2.22 | 4.94 | 4.03 | 14.89 |
| Random read, one at a time (ms) | 1.13 | 1.44 | 1.55 | 1.36 | 1.59 |
| Small-file create (files/s) | 435 | 4,376 | 385 | 3,764 | 357 |
| Small-file read (files/s) | 13,732 | 33,727 | 26,008 | 33,698 | 23,310 |

```bash
bench/run_3fs_profile.sh tcp-inline-wide-conn8-1copy   # 3FS, 1 replica per chain
bench/run_copies_matrix.sh                             # CephFS tuned with pool size 1
```

- 3FS gains the most from dropping to one copy: sequential write 2.7x, random write 3.1x, and a
  single write falls from 14.9 to 4.9 ms. Its replicas are written one after another.
- CephFS sequential write does not change (6,610 vs 6,640 MiB/s), so three copies were not what
  limited it. Its random write goes up 2.9x.
- At one copy 3FS is still behind on writes: 4,652 MiB/s against 6,640 and 8,098, and 8,266
  random-write IOPS against 95,972 and 404,545. Replication does not explain that gap.
- CephFS and BeeGFS use kernel clients; 3FS goes through FUSE, on a patched TCP build
  ([`../docs/3fs-tcp.md`](../docs/3fs-tcp.md)).
- **BeeGFS with mirroring was not run.** BeeGFS 8 refuses to create buddy groups without a licence
  certificate ("no license loaded"). The profile `beegfs-tuned-mirror.yml` and the playbook tasks
  exist but are untested past that error. A buddy group is a pair, so it would be two copies.
- 3FS's placement solver rejects a replication factor of 1; `3fs-deploy.yml` writes the layout
  itself in that case (every storage target is its own chain: 144 chains).

## What is and is not in the database

- In: the raw-disk baseline (3 nodes), four CephFS runs and four BeeGFS runs (default and
  tuned, 8 and 64 jobs each), four 3FS runs on Soft-RoCE (two valid tuned runs, two failed default runs
  flagged `valid = false`), eight 3FS runs over TCP (four profiles, 8 and 64 jobs each), and the
  saved Soft-RoCE and Soft-iWARP link runs.
- Not in: the cross-node jumbo-frame experiments (MTU 3900). Those were run by hand and
  only recorded in `../softroce/README.md`.

## Caveats

- Each test ran once; there are no repeat runs yet, so small differences are not meaningful.
- All load comes from one client. Results are what one client can get, not cluster capacity.
- The sequential write test only lasts as long as it takes to write 32 GiB (about 6 s on CephFS).
- Both teardown playbooks have been run against full deployments and leave all disks empty.
