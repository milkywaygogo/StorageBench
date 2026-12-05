# fio results: 3fs-tuned

```
label: 3fs-tuned
target: /fsbench/3fs/bench  (fuse.hf3fs hf3fs.fsbench /fsbench/3fs)
date: 2026-12-05T04:35:42.977961
client: cpusysj7v000000  kernel 7.0.0-1021-azure
runtime per timed test: 30 s; jobs: 8; file size per job: 4 GiB
```

### /home/milkyway/src/storage/ansible/playbooks/../../bench/results/3fs-tuned/fio

| test | op | MiB/s | IOPS | mean lat (ms) | p99 lat (ms) |
|---|---|---:|---:|---:|---:|
| 01-seq-write-1M | write | 205 | 205 | 603.42 | 977.27 |
| 02-seq-read-1M | read | 1,060 | 1,060 | 120.51 | 173.02 |
| 03-rand-write-4k | write | 2 | 482 | 527.58 | 809.50 |
| 04-rand-read-4k | read | 43 | 11,038 | 23.18 | 32.11 |
| 05-mixed-70r30w-4k | read | 5 | 1,201 | 132.31 | 170.92 |
| 05-mixed-70r30w-4k | write | 2 | 523 | 184.60 | 223.35 |
| 06-rand-write-4k-qd1 | write | 0 | 52 | 19.18 | 22.94 |
| 07-rand-read-4k-qd1 | read | 2 | 396 | 2.53 | 3.95 |
| 08-smallfile-create | write | 1 | 292 | 12.28 | n/a |
| 09-smallfile-read | read | 11 | 2,695 | 1.91 | 3.29 |

delete 40000 small files: 145.251780003 s
