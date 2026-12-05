# fio results: 3fs-tcp-inline-wide-conn8

```
label: 3fs-tcp-inline-wide-conn8
target: /fsbench/3fs/bench  (fuse.hf3fs hf3fs.fsbench /fsbench/3fs)
date: 2026-12-05T15:04:33.709292
client: cpusysj7v000000  kernel 7.0.0-1021-azure
runtime per timed test: 30 s; jobs: 8; file size per job: 4 GiB
```

### /home/milkyway/src/storage/ansible/playbooks/../../bench/results/3fs-tcp-inline-wide-conn8/fio

| test | op | MiB/s | IOPS | mean lat (ms) | p99 lat (ms) |
|---|---|---:|---:|---:|---:|
| 01-seq-write-1M | write | 397 | 397 | 321.38 | 320.86 |
| 02-seq-read-1M | read | 7,841 | 7,841 | 16.29 | 23.46 |
| 03-rand-write-4k | write | 11 | 2,751 | 92.83 | 105.38 |
| 04-rand-read-4k | read | 134 | 34,211 | 7.48 | 10.16 |
| 05-mixed-70r30w-4k | read | 21 | 5,388 | 30.22 | 38.54 |
| 05-mixed-70r30w-4k | write | 9 | 2,313 | 40.10 | 49.02 |
| 06-rand-write-4k-qd1 | write | 0 | 59 | 17.00 | 19.79 |
| 07-rand-read-4k-qd1 | read | 2 | 586 | 1.70 | 2.67 |
| 08-smallfile-create | write | 1 | 317 | 8.77 | n/a |
| 09-smallfile-read | read | 22 | 5,736 | 1.14 | 2.02 |

delete 40000 small files: 140.264337794 s
