# fio results: beegfs

```
label: beegfs
target: /fsbench/beegfs/bench  (beegfs beegfs_nodev /fsbench/beegfs)
date: 2026-12-05T00:36:21.462618
client: cpusysj7v000000  kernel 7.0.0-1021-azure
runtime per timed test: 30 s; jobs: 8; file size per job: 4 GiB
```

### /home/milkyway/src/storage/ansible/playbooks/../../bench/results/beegfs/fio

| test | op | MiB/s | IOPS | mean lat (ms) | p99 lat (ms) |
|---|---|---:|---:|---:|---:|
| 01-seq-write-1M | write | 2,389 | 2,389 | 42.49 | 85.46 |
| 02-seq-read-1M | read | 4,003 | 4,003 | 29.95 | 38.54 |
| 03-rand-write-4k | write | 43 | 10,998 | 22.54 | 30.02 |
| 04-rand-read-4k | read | 41 | 10,432 | 23.76 | 31.06 |
| 05-mixed-70r30w-4k | read | 28 | 7,150 | 24.26 | 31.59 |
| 05-mixed-70r30w-4k | write | 12 | 3,072 | 24.22 | 31.59 |
| 06-rand-write-4k-qd1 | write | 4 | 1,029 | 0.00 | 0.00 |
| 07-rand-read-4k-qd1 | read | 4 | 993 | 0.00 | 0.00 |
| 08-smallfile-create | write | 12 | 2,968 | 0.00 | 0.00 |
| 09-smallfile-read | read | 16 | 4,035 | 0.00 | 0.00 |

delete 40000 small files: 10.557445233 s
