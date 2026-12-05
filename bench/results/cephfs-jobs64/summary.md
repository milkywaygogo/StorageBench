# fio results: cephfs-jobs64

```
label: cephfs-jobs64
target: /fsbench/cephfs/bench  (ceph 172.21.0.4:6789:/ /fsbench/cephfs)
date: 2026-12-05T01:46:34.715934
client: cpusysj7v000000  kernel 7.0.0-1021-azure
runtime per timed test: 30 s; jobs: 64; file size per job: 1 GiB
```

### /home/milkyway/src/storage/ansible/playbooks/../../bench/results/cephfs-jobs64/fio

| test | op | MiB/s | IOPS | mean lat (ms) | p99 lat (ms) |
|---|---|---:|---:|---:|---:|
| 01-seq-write-1M | write | 5,690 | 5,690 | 168.33 | 2197.82 |
| 02-seq-read-1M | read | 9,536 | 9,536 | 106.22 | 2298.48 |
| 03-rand-write-4k | write | 638 | 163,362 | 12.53 | 69.73 |
| 04-rand-read-4k | read | 1,700 | 435,106 | 4.71 | 38.54 |
| 05-mixed-70r30w-4k | read | 1,001 | 256,155 | 3.64 | 25.82 |
| 05-mixed-70r30w-4k | write | 429 | 109,793 | 10.16 | 34.87 |
| 06-rand-write-4k-qd1 | write | 1 | 274 | 3.64 | 5.01 |
| 07-rand-read-4k-qd1 | read | 3 | 733 | 1.36 | 2.31 |
| 08-smallfile-create | write | 13 | 3,358 | 2.48 | 4.05 |
| 09-smallfile-read | read | 135 | 34,453 | 0.88 | 1.48 |

delete 40000 small files: 10.185383707 s
