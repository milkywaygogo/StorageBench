# fio results: 3fs-tcp-rma

```
label: 3fs-tcp-rma
target: /fsbench/3fs/bench  (fuse.hf3fs hf3fs.fsbench /fsbench/3fs)
date: 2026-12-05T09:46:56.707055
client: cpusysj7v000000  kernel 7.0.0-1021-azure
runtime per timed test: 30 s; jobs: 8; file size per job: 4 GiB
```

### /home/milkyway/src/storage/ansible/playbooks/../../bench/results/3fs-tcp-rma/fio

| test | op | MiB/s | IOPS | mean lat (ms) | p99 lat (ms) |
|---|---|---:|---:|---:|---:|
| 01-seq-write-1M | write | 427 | 427 | 298.42 | 304.09 |
| 02-seq-read-1M | read | 2,398 | 2,398 | 53.30 | 88.60 |
| 03-rand-write-4k | write | 2 | 485 | 523.67 | 868.22 |
| 04-rand-read-4k | read | 40 | 10,166 | 25.17 | 33.82 |
| 05-mixed-70r30w-4k | read | 5 | 1,235 | 128.73 | 170.92 |
| 05-mixed-70r30w-4k | write | 2 | 537 | 179.60 | 221.25 |
| 06-rand-write-4k-qd1 | write | 0 | 49 | 20.57 | 23.46 |
| 07-rand-read-4k-qd1 | read | 2 | 390 | 2.56 | 3.88 |
| 08-smallfile-create | write | 1 | 299 | 11.43 | n/a |
| 09-smallfile-read | read | 12 | 2,982 | 1.99 | 3.23 |

delete 40000 small files: 146.350949204 s
