# fio results: cephfs

```
label: cephfs
target: /fsbench/cephfs/bench  (ceph 172.21.0.4:6789:/ /fsbench/cephfs)
date: 2026-12-04T23:31:14.398286
client: cpusysj7v000000  kernel 7.0.0-1020-azure
runtime per timed test: 30 s; jobs: 8; file size per job: 4 GiB
```

### /home/milkyway/src/storage/ansible/playbooks/../../bench/results/cephfs/fio

| test | op | MiB/s | IOPS | mean lat (ms) | p99 lat (ms) |
|---|---|---:|---:|---:|---:|
| 01-seq-write-1M | write | 5,560 | 5,560 | 22.16 | 177.21 |
| 02-seq-read-1M | read | 8,629 | 8,629 | 14.69 | 235.93 |
| 03-rand-write-4k | write | 293 | 74,940 | 3.41 | 7.05 |
| 04-rand-read-4k | read | 987 | 252,795 | 1.00 | 2.21 |
| 05-mixed-70r30w-4k | read | 411 | 105,232 | 0.97 | 2.67 |
| 05-mixed-70r30w-4k | write | 176 | 45,156 | 3.35 | 6.72 |
| 06-rand-write-4k-qd1 | write | 1 | 280 | 3.54 | 4.95 |
| 07-rand-read-4k-qd1 | read | 3 | 858 | 1.15 | 2.11 |
| 08-smallfile-create | write | 11 | 2,810 | 2.26 | 3.72 |
| 09-smallfile-read | read | 35 | 8,883 | 0.87 | 1.61 |

delete 40000 small files: 8.431015469 s
