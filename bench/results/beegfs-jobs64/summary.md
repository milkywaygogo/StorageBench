# fio results: beegfs-jobs64

```
label: beegfs-jobs64
target: /fsbench/beegfs/bench  (beegfs beegfs_nodev /fsbench/beegfs)
date: 2026-12-05T00:54:35.159727
client: cpusysj7v000000  kernel 7.0.0-1021-azure
runtime per timed test: 30 s; jobs: 64; file size per job: 1 GiB
```

### /home/milkyway/src/storage/ansible/playbooks/../../bench/results/beegfs-jobs64/fio

| test | op | MiB/s | IOPS | mean lat (ms) | p99 lat (ms) |
|---|---|---:|---:|---:|---:|
| 01-seq-write-1M | write | 5,689 | 5,689 | 147.21 | 325.06 |
| 02-seq-read-1M | read | 7,556 | 7,556 | 135.12 | 244.32 |
| 03-rand-write-4k | write | 136 | 34,912 | 58.58 | 114.82 |
| 04-rand-read-4k | read | 132 | 33,859 | 60.40 | 117.96 |
| 05-mixed-70r30w-4k | read | 94 | 23,983 | 59.72 | 114.82 |
| 05-mixed-70r30w-4k | write | 40 | 10,278 | 59.61 | 114.82 |
| 06-rand-write-4k-qd1 | write | 4 | 1,003 | 1.00 | n/a |
| 07-rand-read-4k-qd1 | read | 4 | 933 | 1.07 | n/a |
| 08-smallfile-create | write | 2 | 468 | 1.20 | n/a |
| 09-smallfile-read | read | 12 | 3,066 | 0.87 | n/a |

delete 40000 small files: 80.461025458 s
