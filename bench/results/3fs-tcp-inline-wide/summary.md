# fio results: 3fs-tcp-inline-wide

```
label: 3fs-tcp-inline-wide
target: /fsbench/3fs/bench  (fuse.hf3fs hf3fs.fsbench /fsbench/3fs)
date: 2026-12-05T09:09:18.595752
client: cpusysj7v000000  kernel 7.0.0-1021-azure
runtime per timed test: 30 s; jobs: 8; file size per job: 4 GiB
```

### /home/milkyway/src/storage/ansible/playbooks/../../bench/results/3fs-tcp-inline-wide/fio

| test | op | MiB/s | IOPS | mean lat (ms) | p99 lat (ms) |
|---|---|---:|---:|---:|---:|
| 01-seq-write-1M | write | 488 | 488 | 260.35 | 267.39 |
| 02-seq-read-1M | read | 3,101 | 3,101 | 41.19 | 68.68 |
| 03-rand-write-4k | write | 11 | 2,738 | 93.27 | 109.58 |
| 04-rand-read-4k | read | 126 | 32,155 | 7.96 | 10.55 |
| 05-mixed-70r30w-4k | read | 21 | 5,410 | 30.10 | 38.54 |
| 05-mixed-70r30w-4k | write | 9 | 2,323 | 39.92 | 49.02 |
| 06-rand-write-4k-qd1 | write | 0 | 60 | 16.54 | 19.27 |
| 07-rand-read-4k-qd1 | read | 2 | 634 | 1.58 | 2.38 |
| 08-smallfile-create | write | 1 | 310 | 8.77 | n/a |
| 09-smallfile-read | read | 16 | 4,032 | 1.12 | 2.11 |

delete 40000 small files: 134.742177402 s
