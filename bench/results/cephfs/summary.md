# fio results: cephfs

```
label: cephfs
target: /fsbench/cephfs/bench  (ceph 172.21.0.4:6789:/ /fsbench/cephfs)
date: 2026-12-05T01:42:39.344479
client: cpusysj7v000000  kernel 7.0.0-1021-azure
runtime per timed test: 30 s; jobs: 8; file size per job: 4 GiB
```

### /home/milkyway/src/storage/ansible/playbooks/../../bench/results/cephfs/fio

| test | op | MiB/s | IOPS | mean lat (ms) | p99 lat (ms) |
|---|---|---:|---:|---:|---:|
| 01-seq-write-1M | write | 4,654 | 4,654 | 26.79 | 198.18 |
| 02-seq-read-1M | read | 9,434 | 9,434 | 13.56 | 162.53 |
| 03-rand-write-4k | write | 237 | 60,740 | 4.21 | 15.01 |
| 04-rand-read-4k | read | 890 | 227,966 | 1.12 | 2.06 |
| 05-mixed-70r30w-4k | read | 383 | 97,971 | 0.96 | 3.13 |
| 05-mixed-70r30w-4k | write | 164 | 42,033 | 3.84 | 14.48 |
| 06-rand-write-4k-qd1 | write | 1 | 238 | 4.20 | 6.13 |
| 07-rand-read-4k-qd1 | read | 3 | 771 | 1.30 | 2.28 |
| 08-smallfile-create | write | 10 | 2,441 | 2.55 | 4.23 |
| 09-smallfile-read | read | 17 | 4,377 | 1.74 | 1.94 |

delete 40000 small files: 9.324529886 s
