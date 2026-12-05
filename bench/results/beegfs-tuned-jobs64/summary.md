# fio results: beegfs-tuned-jobs64

```
label: beegfs-tuned-jobs64
target: /fsbench/beegfs/bench  (beegfs beegfs_nodev /fsbench/beegfs)
date: 2026-12-05T01:16:27.621328
client: cpusysj7v000000  kernel 7.0.0-1021-azure
runtime per timed test: 30 s; jobs: 64; file size per job: 1 GiB
```

### /home/milkyway/src/storage/ansible/playbooks/../../bench/results/beegfs-tuned-jobs64/fio

| test | op | MiB/s | IOPS | mean lat (ms) | p99 lat (ms) |
|---|---|---:|---:|---:|---:|
| 01-seq-write-1M | write | 8,098 | 8,098 | 112.51 | 168.82 |
| 02-seq-read-1M | read | 10,823 | 10,823 | 94.44 | 122.16 |
| 03-rand-write-4k | write | 375 | 95,972 | 21.33 | 27.39 |
| 04-rand-read-4k | read | 347 | 88,926 | 23.02 | 29.23 |
| 05-mixed-70r30w-4k | read | 243 | 62,229 | 23.05 | 29.23 |
| 05-mixed-70r30w-4k | write | 104 | 26,650 | 22.99 | 29.23 |
| 06-rand-write-4k-qd1 | write | 4 | 985 | 1.01 | n/a |
| 07-rand-read-4k-qd1 | read | 3 | 886 | 1.13 | n/a |
| 08-smallfile-create | write | 2 | 435 | 1.24 | n/a |
| 09-smallfile-read | read | 54 | 13,732 | 0.82 | n/a |

delete 40000 small files: 84.482876070 s
