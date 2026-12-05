# fio results: 3fs-tcp

```
label: 3fs-tcp
target: /fsbench/3fs/bench  (fuse.hf3fs hf3fs.fsbench /fsbench/3fs)
date: 2026-12-05T07:38:58.500274
client: cpusysj7v000000  kernel 7.0.0-1021-azure
runtime per timed test: 30 s; jobs: 8; file size per job: 4 GiB
```

### /home/milkyway/src/storage/ansible/playbooks/../../bench/results/3fs-tcp/fio

| test | op | MiB/s | IOPS | mean lat (ms) | p99 lat (ms) |
|---|---|---:|---:|---:|---:|
| 01-seq-write-1M | write | 168 | 168 | 759.78 | 759.17 |
| 02-seq-read-1M | read | 1,894 | 1,894 | 67.47 | 85.46 |
| 03-rand-write-4k | write | 2 | 609 | 417.80 | 599.79 |
| 04-rand-read-4k | read | 64 | 16,451 | 15.56 | 22.15 |
| 05-mixed-70r30w-4k | read | 6 | 1,558 | 101.76 | 135.27 |
| 05-mixed-70r30w-4k | write | 3 | 676 | 143.36 | 179.31 |
| 06-rand-write-4k-qd1 | write | 0 | 61 | 16.38 | 19.53 |
| 07-rand-read-4k-qd1 | read | 2 | 580 | 1.72 | 2.57 |
| 08-smallfile-create | write | 1 | 318 | 8.92 | n/a |
| 09-smallfile-read | read | 23 | 5,941 | 1.22 | 2.02 |

delete 40000 small files: 132.879086706 s
