# fio results: 3fs-tcp-inline-wide-conn8-jobs64

```
label: 3fs-tcp-inline-wide-conn8-jobs64
target: /fsbench/3fs/bench  (fuse.hf3fs hf3fs.fsbench /fsbench/3fs)
date: 2026-12-05T15:16:01.580109
client: cpusysj7v000000  kernel 7.0.0-1021-azure
runtime per timed test: 30 s; jobs: 64; file size per job: 1 GiB
```

### /home/milkyway/src/storage/ansible/playbooks/../../bench/results/3fs-tcp-inline-wide-conn8-jobs64/fio

| test | op | MiB/s | IOPS | mean lat (ms) | p99 lat (ms) |
|---|---|---:|---:|---:|---:|
| 01-seq-write-1M | write | 1,696 | 1,696 | 561.53 | 826.28 |
| 02-seq-read-1M | read | 7,668 | 7,668 | 133.23 | 175.11 |
| 03-rand-write-4k | write | 10 | 2,670 | 755.51 | 1019.22 |
| 04-rand-read-4k | read | 133 | 33,947 | 60.26 | 79.17 |
| 05-mixed-70r30w-4k | read | 21 | 5,323 | 264.92 | 320.86 |
| 05-mixed-70r30w-4k | write | 9 | 2,287 | 273.18 | 329.25 |
| 06-rand-write-4k-qd1 | write | 0 | 67 | 14.89 | 19.53 |
| 07-rand-read-4k-qd1 | read | 2 | 629 | 1.59 | 2.57 |
| 08-smallfile-create | write | 1 | 357 | 8.95 | n/a |
| 09-smallfile-read | read | 91 | 23,310 | 1.60 | 1.65 |

delete 40000 small files: 131.331729654 s
