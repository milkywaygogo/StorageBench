# fio results: 3fs-tcp-inline-wide-conn8-1copy

```
label: 3fs-tcp-inline-wide-conn8-1copy
target: /fsbench/3fs/bench  (fuse.hf3fs hf3fs.fsbench /fsbench/3fs)
date: 2026-12-05T17:03:50.198287
client: cpusysj7v000000  kernel 7.0.0-1021-azure
runtime per timed test: 30 s; jobs: 8; file size per job: 4 GiB
```

### /home/milkyway/src/storage/ansible/playbooks/../../bench/results/3fs-tcp-inline-wide-conn8-1copy/fio

| test | op | MiB/s | IOPS | mean lat (ms) | p99 lat (ms) |
|---|---|---:|---:|---:|---:|
| 01-seq-write-1M | write | 1,329 | 1,329 | 94.32 | 99.09 |
| 02-seq-read-1M | read | 7,512 | 7,512 | 17.01 | 25.56 |
| 03-rand-write-4k | write | 33 | 8,492 | 30.11 | 36.96 |
| 04-rand-read-4k | read | 132 | 33,745 | 7.58 | 10.68 |
| 05-mixed-70r30w-4k | read | 49 | 12,508 | 13.55 | 17.96 |
| 05-mixed-70r30w-4k | write | 21 | 5,366 | 16.08 | 20.84 |
| 06-rand-write-4k-qd1 | write | 1 | 209 | 4.79 | 6.78 |
| 07-rand-read-4k-qd1 | read | 2 | 594 | 1.68 | 2.74 |
| 08-smallfile-create | write | 1 | 318 | 3.12 | n/a |
| 09-smallfile-read | read | 14 | 3,706 | 1.17 | 2.24 |

delete 40000 small files: 137.679644519 s
