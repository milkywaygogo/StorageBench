# fio results: 3fs-tcp-inline-wide-jobs64

```
label: 3fs-tcp-inline-wide-jobs64
target: /fsbench/3fs/bench  (fuse.hf3fs hf3fs.fsbench /fsbench/3fs)
date: 2026-12-05T09:20:17.178171
client: cpusysj7v000000  kernel 7.0.0-1021-azure
runtime per timed test: 30 s; jobs: 64; file size per job: 1 GiB
```

### /home/milkyway/src/storage/ansible/playbooks/../../bench/results/3fs-tcp-inline-wide-jobs64/fio

| test | op | MiB/s | IOPS | mean lat (ms) | p99 lat (ms) |
|---|---|---:|---:|---:|---:|
| 01-seq-write-1M | write | 998 | 998 | 967.10 | 1350.57 |
| 02-seq-read-1M | read | 3,236 | 3,236 | 314.84 | 442.50 |
| 03-rand-write-4k | write | 11 | 2,720 | 741.20 | 1002.44 |
| 04-rand-read-4k | read | 124 | 31,829 | 64.27 | 85.46 |
| 05-mixed-70r30w-4k | read | 21 | 5,330 | 264.50 | 320.86 |
| 05-mixed-70r30w-4k | write | 9 | 2,291 | 272.71 | 329.25 |
| 06-rand-write-4k-qd1 | write | 0 | 66 | 15.16 | 19.27 |
| 07-rand-read-4k-qd1 | read | 3 | 658 | 1.52 | 2.41 |
| 08-smallfile-create | write | 1 | 359 | 8.47 | n/a |
| 09-smallfile-read | read | 88 | 22,472 | 2.02 | 1.96 |

delete 40000 small files: 139.277054654 s
