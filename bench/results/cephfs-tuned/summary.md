# fio results: cephfs-tuned

```
label: cephfs-tuned
target: /fsbench/cephfs/bench  (ceph 172.21.0.4:6789:/ /fsbench/cephfs)
date: 2026-12-05T01:57:51.692449
client: cpusysj7v000000  kernel 7.0.0-1021-azure
runtime per timed test: 30 s; jobs: 8; file size per job: 4 GiB
```

### /home/milkyway/src/storage/ansible/playbooks/../../bench/results/cephfs-tuned/fio

| test | op | MiB/s | IOPS | mean lat (ms) | p99 lat (ms) |
|---|---|---:|---:|---:|---:|
| 01-seq-write-1M | write | 5,998 | 5,998 | 20.95 | 89.65 |
| 02-seq-read-1M | read | 10,574 | 10,574 | 12.09 | 112.72 |
| 03-rand-write-4k | write | 239 | 61,058 | 4.19 | 12.39 |
| 04-rand-read-4k | read | 975 | 249,656 | 1.02 | 1.78 |
| 05-mixed-70r30w-4k | read | 386 | 98,717 | 0.97 | 3.00 |
| 05-mixed-70r30w-4k | write | 165 | 42,359 | 3.77 | 11.21 |
| 06-rand-write-4k-qd1 | write | 1 | 264 | 3.78 | 5.14 |
| 07-rand-read-4k-qd1 | read | 3 | 744 | 1.34 | 2.31 |
| 08-smallfile-create | write | 8 | 1,969 | 3.17 | 4.23 |
| 09-smallfile-read | read | 30 | 7,688 | 1.02 | 1.74 |

delete 40000 small files: 9.430623910 s
