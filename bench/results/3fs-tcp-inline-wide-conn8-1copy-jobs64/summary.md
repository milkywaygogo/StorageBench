# fio results: 3fs-tcp-inline-wide-conn8-1copy-jobs64

```
label: 3fs-tcp-inline-wide-conn8-1copy-jobs64
target: /fsbench/3fs/bench  (fuse.hf3fs hf3fs.fsbench /fsbench/3fs)
date: 2026-12-05T17:14:21.228088
client: cpusysj7v000000  kernel 7.0.0-1021-azure
runtime per timed test: 30 s; jobs: 64; file size per job: 1 GiB
```

### /home/milkyway/src/storage/ansible/playbooks/../../bench/results/3fs-tcp-inline-wide-conn8-1copy-jobs64/fio

| test | op | MiB/s | IOPS | mean lat (ms) | p99 lat (ms) |
|---|---|---:|---:|---:|---:|
| 01-seq-write-1M | write | 4,652 | 4,652 | 215.68 | 244.32 |
| 02-seq-read-1M | read | 7,226 | 7,226 | 141.34 | 183.50 |
| 03-rand-write-4k | write | 32 | 8,266 | 246.24 | 295.70 |
| 04-rand-read-4k | read | 131 | 33,607 | 60.87 | 80.22 |
| 05-mixed-70r30w-4k | read | 49 | 12,430 | 114.62 | 145.75 |
| 05-mixed-70r30w-4k | write | 21 | 5,326 | 115.78 | 147.85 |
| 06-rand-write-4k-qd1 | write | 1 | 202 | 4.94 | 6.91 |
| 07-rand-read-4k-qd1 | read | 3 | 643 | 1.55 | 2.70 |
| 08-smallfile-create | write | 2 | 385 | 3.13 | n/a |
| 09-smallfile-read | read | 102 | 26,008 | 1.93 | 1.76 |

delete 40000 small files: 140.700873350 s
