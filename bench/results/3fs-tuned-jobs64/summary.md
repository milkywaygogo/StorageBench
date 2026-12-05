# fio results: 3fs-tuned-jobs64

```
label: 3fs-tuned-jobs64
target: /fsbench/3fs/bench  (fuse.hf3fs hf3fs.fsbench /fsbench/3fs)
date: 2026-12-05T04:50:00.310068
client: cpusysj7v000000  kernel 7.0.0-1021-azure
runtime per timed test: 30 s; jobs: 64; file size per job: 1 GiB
```

### /home/milkyway/src/storage/ansible/playbooks/../../bench/results/3fs-tuned-jobs64/fio

| test | op | MiB/s | IOPS | mean lat (ms) | p99 lat (ms) |
|---|---|---:|---:|---:|---:|
| 01-seq-write-1M | write | 212 | 212 | 4737.96 | 6073.35 |
| 02-seq-read-1M | read | 1,070 | 1,070 | 943.64 | 1149.24 |
| 03-rand-write-4k | write | 2 | 477 | 3971.87 | 5804.92 |
| 04-rand-read-4k | read | 43 | 10,983 | 185.88 | 225.44 |
| 05-mixed-70r30w-4k | read | 5 | 1,208 | 1143.75 | 1501.56 |
| 05-mixed-70r30w-4k | write | 2 | 530 | 1184.96 | 1551.89 |
| 06-rand-write-4k-qd1 | write | 0 | 50 | 20.14 | 23.46 |
| 07-rand-read-4k-qd1 | read | 2 | 396 | 2.52 | 3.92 |
| 08-smallfile-create | write | 1 | 334 | 11.80 | n/a |
| 09-smallfile-read | read | 42 | 10,793 | 5.59 | 7.11 |

delete 40000 small files: 138.167731892 s
