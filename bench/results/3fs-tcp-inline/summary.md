# fio results: 3fs-tcp-inline

```
label: 3fs-tcp-inline
target: /fsbench/3fs/bench  (fuse.hf3fs hf3fs.fsbench /fsbench/3fs)
date: 2026-12-05T08:35:22.418285
client: cpusysj7v000000  kernel 7.0.0-1021-azure
runtime per timed test: 30 s; jobs: 8; file size per job: 4 GiB
```

### /home/milkyway/src/storage/ansible/playbooks/../../bench/results/3fs-tcp-inline/fio

| test | op | MiB/s | IOPS | mean lat (ms) | p99 lat (ms) |
|---|---|---:|---:|---:|---:|
| 01-seq-write-1M | write | 448 | 448 | 283.63 | 295.70 |
| 02-seq-read-1M | read | 3,267 | 3,267 | 39.11 | 67.63 |
| 03-rand-write-4k | write | 2 | 633 | 402.14 | 591.40 |
| 04-rand-read-4k | read | 76 | 19,384 | 13.20 | 19.27 |
| 05-mixed-70r30w-4k | read | 6 | 1,517 | 104.59 | 135.27 |
| 05-mixed-70r30w-4k | write | 3 | 657 | 147.50 | 179.31 |
| 06-rand-write-4k-qd1 | write | 0 | 63 | 15.94 | 18.74 |
| 07-rand-read-4k-qd1 | read | 2 | 635 | 1.57 | 2.41 |
| 08-smallfile-create | write | 1 | 310 | 8.73 | n/a |
| 09-smallfile-read | read | 16 | 4,080 | 1.12 | 2.09 |

delete 40000 small files: 134.667345177 s
