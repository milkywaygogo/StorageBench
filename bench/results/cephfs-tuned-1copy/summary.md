# fio results: cephfs-tuned-1copy

```
label: cephfs-tuned-1copy
target: /fsbench/cephfs/bench  (ceph 172.21.0.4:6789:/ /fsbench/cephfs)
date: 2026-12-05T17:33:44.710757
client: cpusysj7v000000  kernel 7.0.0-1021-azure
runtime per timed test: 30 s; jobs: 8; file size per job: 4 GiB
```

### /home/milkyway/src/storage/ansible/playbooks/../../bench/results/cephfs-tuned-1copy/fio

| test | op | MiB/s | IOPS | mean lat (ms) | p99 lat (ms) |
|---|---|---:|---:|---:|---:|
| 01-seq-write-1M | write | 6,418 | 6,418 | 19.22 | 139.46 |
| 02-seq-read-1M | read | 10,771 | 10,771 | 11.88 | 84.41 |
| 03-rand-write-4k | write | 483 | 123,668 | 2.07 | 14.88 |
| 04-rand-read-4k | read | 949 | 242,886 | 1.05 | 1.74 |
| 05-mixed-70r30w-4k | read | 591 | 151,396 | 0.86 | 1.74 |
| 05-mixed-70r30w-4k | write | 254 | 64,905 | 1.93 | 10.42 |
| 06-rand-write-4k-qd1 | write | 2 | 445 | 2.25 | 4.29 |
| 07-rand-read-4k-qd1 | read | 3 | 701 | 1.43 | 2.31 |
| 08-smallfile-create | write | 14 | 3,513 | 1.60 | 2.83 |
| 09-smallfile-read | read | 30 | 7,615 | 1.03 | 1.76 |

delete 40000 small files: 8.413870198 s
