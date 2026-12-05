# fio results: 3fs-tcp-rma-jobs64

```
label: 3fs-tcp-rma-jobs64
target: /fsbench/3fs/bench  (fuse.hf3fs hf3fs.fsbench /fsbench/3fs)
date: 2026-12-05T09:59:12.621955
client: cpusysj7v000000  kernel 7.0.0-1021-azure
runtime per timed test: 30 s; jobs: 64; file size per job: 1 GiB
```

### /home/milkyway/src/storage/ansible/playbooks/../../bench/results/3fs-tcp-rma-jobs64/fio

| test | op | MiB/s | IOPS | mean lat (ms) | p99 lat (ms) |
|---|---|---:|---:|---:|---:|
| 01-seq-write-1M | write | 436 | 436 | 2279.32 | 3506.44 |
| 02-seq-read-1M | read | 2,454 | 2,454 | 412.09 | 675.28 |
| 03-rand-write-4k | write | 2 | 516 | 3711.08 | 4999.61 |
| 04-rand-read-4k | read | 41 | 10,414 | 196.00 | 246.42 |
| 05-mixed-70r30w-4k | read | 5 | 1,227 | 1127.33 | 1451.23 |
| 05-mixed-70r30w-4k | write | 2 | 537 | 1164.21 | 1484.78 |
| 06-rand-write-4k-qd1 | write | 0 | 55 | 18.24 | 23.46 |
| 07-rand-read-4k-qd1 | read | 2 | 420 | 2.38 | 3.72 |
| 08-smallfile-create | write | 1 | 346 | 11.59 | n/a |
| 09-smallfile-read | read | 39 | 10,073 | 5.92 | 7.83 |

delete 40000 small files: 145.183694811 s
