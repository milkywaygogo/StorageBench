# fio results: 3fs-tcp-inline-jobs64

```
label: 3fs-tcp-inline-jobs64
target: /fsbench/3fs/bench  (fuse.hf3fs hf3fs.fsbench /fsbench/3fs)
date: 2026-12-05T08:46:38.580241
client: cpusysj7v000000  kernel 7.0.0-1021-azure
runtime per timed test: 30 s; jobs: 64; file size per job: 1 GiB
```

### /home/milkyway/src/storage/ansible/playbooks/../../bench/results/3fs-tcp-inline-jobs64/fio

| test | op | MiB/s | IOPS | mean lat (ms) | p99 lat (ms) |
|---|---|---:|---:|---:|---:|
| 01-seq-write-1M | write | 463 | 463 | 2116.80 | 2801.80 |
| 02-seq-read-1M | read | 3,273 | 3,273 | 310.09 | 450.89 |
| 03-rand-write-4k | write | 3 | 648 | 3004.47 | 4110.42 |
| 04-rand-read-4k | read | 75 | 19,117 | 106.94 | 139.46 |
| 05-mixed-70r30w-4k | read | 6 | 1,527 | 909.05 | 1233.13 |
| 05-mixed-70r30w-4k | write | 3 | 665 | 943.85 | 1266.68 |
| 06-rand-write-4k-qd1 | write | 0 | 66 | 15.16 | 19.27 |
| 07-rand-read-4k-qd1 | read | 3 | 720 | 1.39 | 2.28 |
| 08-smallfile-create | write | 1 | 362 | 9.00 | n/a |
| 09-smallfile-read | read | 74 | 18,993 | 3.05 | 4.29 |

delete 40000 small files: 144.889074939 s
