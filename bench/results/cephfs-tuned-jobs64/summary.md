# fio results: cephfs-tuned-jobs64

```
label: cephfs-tuned-jobs64
target: /fsbench/cephfs/bench  (ceph 172.21.0.4:6789:/ /fsbench/cephfs)
date: 2026-12-05T02:01:44.535028
client: cpusysj7v000000  kernel 7.0.0-1021-azure
runtime per timed test: 30 s; jobs: 64; file size per job: 1 GiB
```

### /home/milkyway/src/storage/ansible/playbooks/../../bench/results/cephfs-tuned-jobs64/fio

| test | op | MiB/s | IOPS | mean lat (ms) | p99 lat (ms) |
|---|---|---:|---:|---:|---:|
| 01-seq-write-1M | write | 6,610 | 6,610 | 143.44 | 1182.79 |
| 02-seq-read-1M | read | 10,369 | 10,369 | 97.78 | 2499.81 |
| 03-rand-write-4k | write | 538 | 137,733 | 14.87 | 46.40 |
| 04-rand-read-4k | read | 1,420 | 363,446 | 5.63 | 44.83 |
| 05-mixed-70r30w-4k | read | 907 | 232,180 | 3.54 | 19.53 |
| 05-mixed-70r30w-4k | write | 389 | 99,515 | 12.30 | 35.39 |
| 06-rand-write-4k-qd1 | write | 1 | 248 | 4.03 | 5.34 |
| 07-rand-read-4k-qd1 | read | 3 | 736 | 1.36 | 2.31 |
| 08-smallfile-create | write | 15 | 3,764 | 2.51 | 3.95 |
| 09-smallfile-read | read | 132 | 33,698 | 0.88 | 1.37 |

delete 40000 small files: 8.938438472 s
