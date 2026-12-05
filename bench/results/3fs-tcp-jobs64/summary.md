# fio results: 3fs-tcp-jobs64

```
label: 3fs-tcp-jobs64
target: /fsbench/3fs/bench  (fuse.hf3fs hf3fs.fsbench /fsbench/3fs)
date: 2026-12-05T07:51:50.615447
client: cpusysj7v000000  kernel 7.0.0-1021-azure
runtime per timed test: 30 s; jobs: 64; file size per job: 1 GiB
```

### /home/milkyway/src/storage/ansible/playbooks/../../bench/results/3fs-tcp-jobs64/fio

| test | op | MiB/s | IOPS | mean lat (ms) | p99 lat (ms) |
|---|---|---:|---:|---:|---:|
| 01-seq-write-1M | write | 169 | 169 | 5894.86 | 7482.64 |
| 02-seq-read-1M | read | 1,889 | 1,889 | 533.88 | 675.28 |
| 03-rand-write-4k | write | 2 | 612 | 3161.94 | 4395.63 |
| 04-rand-read-4k | read | 65 | 16,726 | 122.17 | 158.33 |
| 05-mixed-70r30w-4k | read | 6 | 1,471 | 942.54 | 1249.90 |
| 05-mixed-70r30w-4k | write | 3 | 642 | 977.39 | 1283.46 |
| 06-rand-write-4k-qd1 | write | 0 | 58 | 17.30 | 20.32 |
| 07-rand-read-4k-qd1 | read | 2 | 603 | 1.66 | 2.54 |
| 08-smallfile-create | write | 1 | 345 | 9.28 | n/a |
| 09-smallfile-read | read | 64 | 16,427 | 3.56 | 5.21 |

delete 40000 small files: 139.386206549 s
