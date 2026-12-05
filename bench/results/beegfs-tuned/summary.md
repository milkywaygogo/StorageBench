# fio results: beegfs-tuned

```
label: beegfs-tuned
target: /fsbench/beegfs/bench  (beegfs beegfs_nodev /fsbench/beegfs)
date: 2026-12-05T01:06:13.399880
client: cpusysj7v000000  kernel 7.0.0-1021-azure
runtime per timed test: 30 s; jobs: 8; file size per job: 4 GiB
```

### /home/milkyway/src/storage/ansible/playbooks/../../bench/results/beegfs-tuned/fio

| test | op | MiB/s | IOPS | mean lat (ms) | p99 lat (ms) |
|---|---|---:|---:|---:|---:|
| 01-seq-write-1M | write | 2,992 | 2,992 | 39.65 | 54.79 |
| 02-seq-read-1M | read | 3,379 | 3,379 | 37.84 | 42.21 |
| 03-rand-write-4k | write | 37 | 9,534 | 26.84 | 32.64 |
| 04-rand-read-4k | read | 35 | 8,861 | 28.87 | 34.87 |
| 05-mixed-70r30w-4k | read | 25 | 6,310 | 28.38 | 34.34 |
| 05-mixed-70r30w-4k | write | 11 | 2,710 | 28.34 | 34.34 |
| 06-rand-write-4k-qd1 | write | 5 | 1,180 | 0.85 | n/a |
| 07-rand-read-4k-qd1 | read | 4 | 1,112 | 0.90 | n/a |
| 08-smallfile-create | write | 2 | 485 | 1.24 | n/a |
| 09-smallfile-read | read | 7 | 1,830 | 1.01 | n/a |

delete 40000 small files: 76.616041504 s
