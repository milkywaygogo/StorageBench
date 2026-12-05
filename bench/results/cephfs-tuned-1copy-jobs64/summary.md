# fio results: cephfs-tuned-1copy-jobs64

```
label: cephfs-tuned-1copy-jobs64
target: /fsbench/cephfs/bench  (ceph 172.21.0.4:6789:/ /fsbench/cephfs)
date: 2026-12-05T17:37:28.215250
client: cpusysj7v000000  kernel 7.0.0-1021-azure
runtime per timed test: 30 s; jobs: 64; file size per job: 1 GiB
```

### /home/milkyway/src/storage/ansible/playbooks/../../bench/results/cephfs-tuned-1copy-jobs64/fio

| test | op | MiB/s | IOPS | mean lat (ms) | p99 lat (ms) |
|---|---|---:|---:|---:|---:|
| 01-seq-write-1M | write | 6,640 | 6,640 | 145.90 | 1035.99 |
| 02-seq-read-1M | read | 10,684 | 10,684 | 95.16 | 1367.34 |
| 03-rand-write-4k | write | 1,580 | 404,545 | 5.06 | 30.54 |
| 04-rand-read-4k | read | 2,321 | 594,200 | 3.45 | 26.08 |
| 05-mixed-70r30w-4k | read | 1,572 | 402,440 | 2.88 | 14.22 |
| 05-mixed-70r30w-4k | write | 674 | 172,539 | 5.14 | 27.66 |
| 06-rand-write-4k-qd1 | write | 2 | 450 | 2.22 | 3.65 |
| 07-rand-read-4k-qd1 | read | 3 | 694 | 1.44 | 2.34 |
| 08-smallfile-create | write | 17 | 4,376 | 1.56 | 3.13 |
| 09-smallfile-read | read | 132 | 33,727 | 0.89 | 1.55 |

delete 40000 small files: 8.900772617 s
