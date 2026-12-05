# Storage-service stage latency per fio test: 3fs-tcp-inline-wide-conn8

Mean milliseconds per operation inside the storage services (all nodes, weighted by count),
and operations per second summed over the nodes. A write passes through `req_write` on the
head of its chain only; `do_update`/`engine_*` run once per replica.

### 01-seq-write-1M

| stage | ops/s | mean ms |
|---|---:|---:|
| req_write | 395 | 15.168 |
| reliable_update | 1,184 | 9.154 |
| do_update | 1,184 | 1.748 |
| engine_update | 1,184 | 1.559 |
| reliable_forward | 1,184 | 6.142 |
| do_commit | 1,184 | 0.853 |
| engine_commit | 1,184 | 0.738 |
| req_update | 789 | 6.336 |
| update_remote | 789 | 9.095 |
| wait_channel_lock | 1,184 | 0.007 |
| wait_chunk_lock | 1,184 | 0.006 |

### 02-seq-read-1M

| stage | ops/s | mean ms |
|---|---:|---:|
| req_read | 7,883 | 0.749 |
| aio_enqueue | 7,883 | 0.006 |
| wait_aio | 7,883 | 0.633 |
| io_collect | 7,883 | 0.005 |
| io_getevents | 7,883 | 0.544 |
| io_submit | 7,883 | 0.040 |
| read_prepare_buffer | 7,883 | 0.000 |
| read_prepare_target | 7,883 | 0.002 |
| wait_aio_and_post | 7,884 | 0.740 |

### 03-rand-write-4k

| stage | ops/s | mean ms |
|---|---:|---:|
| req_write | 2,751 | 10.388 |
| reliable_update | 8,255 | 6.716 |
| do_update | 8,254 | 2.166 |
| engine_update | 8,254 | 2.113 |
| reliable_forward | 8,254 | 3.814 |
| do_commit | 8,255 | 0.695 |
| engine_commit | 8,254 | 0.642 |
| req_update | 5,503 | 4.890 |
| update_remote | 5,503 | 5.718 |
| wait_channel_lock | 8,254 | 0.003 |
| wait_chunk_lock | 8,255 | 0.004 |

### 04-rand-read-4k

| stage | ops/s | mean ms |
|---|---:|---:|
| req_read | 34,209 | 0.159 |
| aio_enqueue | 34,209 | 0.005 |
| wait_aio | 34,209 | 0.152 |
| io_collect | 34,209 | 0.002 |
| io_getevents | 34,209 | 0.120 |
| io_submit | 34,207 | 0.008 |
| read_prepare_buffer | 34,210 | 0.000 |
| read_prepare_target | 34,209 | 0.001 |
| wait_aio_and_post | 34,208 | 0.152 |

### 05-mixed-70r30w-4k

| stage | ops/s | mean ms |
|---|---:|---:|
| req_write | 2,318 | 10.196 |
| reliable_update | 6,953 | 6.589 |
| do_update | 6,953 | 2.131 |
| engine_update | 6,953 | 2.078 |
| reliable_forward | 6,953 | 3.748 |
| do_commit | 6,953 | 0.671 |
| engine_commit | 6,953 | 0.620 |
| req_read | 5,395 | 0.239 |
| aio_enqueue | 5,395 | 0.006 |
| wait_aio | 5,395 | 0.230 |
| io_collect | 5,395 | 0.005 |
| io_getevents | 5,395 | 0.175 |
| io_submit | 5,395 | 0.013 |
| read_prepare_buffer | 5,395 | 0.000 |
| read_prepare_target | 5,395 | 0.001 |
| req_update | 4,636 | 4.797 |
| update_remote | 4,635 | 5.619 |
| wait_aio_and_post | 5,396 | 0.231 |
| wait_channel_lock | 6,953 | 0.003 |
| wait_chunk_lock | 6,953 | 0.004 |

### 06-rand-write-4k-qd1

| stage | ops/s | mean ms |
|---|---:|---:|
| req_write | 59 | 14.547 |
| reliable_update | 176 | 9.176 |
| do_update | 176 | 2.611 |
| engine_update | 176 | 2.455 |
| reliable_forward | 176 | 5.475 |
| do_commit | 176 | 1.014 |
| engine_commit | 176 | 0.861 |
| req_update | 117 | 6.517 |
| update_remote | 117 | 8.209 |
| wait_channel_lock | 176 | 0.009 |
| wait_chunk_lock | 176 | 0.008 |

### 07-rand-read-4k-qd1

| stage | ops/s | mean ms |
|---|---:|---:|
| req_read | 588 | 0.427 |
| aio_enqueue | 588 | 0.010 |
| wait_aio | 588 | 0.411 |
| io_collect | 588 | 0.010 |
| io_getevents | 588 | 0.254 |
| io_submit | 588 | 0.035 |
| read_prepare_buffer | 588 | 0.001 |
| read_prepare_target | 588 | 0.003 |
| wait_aio_and_post | 588 | 0.412 |

### 08-smallfile-create

| stage | ops/s | mean ms |
|---|---:|---:|
| req_write | 310 | 7.364 |
| reliable_update | 930 | 4.572 |
| do_update | 930 | 0.988 |
| engine_update | 930 | 0.879 |
| reliable_forward | 930 | 2.800 |
| do_commit | 930 | 0.743 |
| engine_commit | 930 | 0.642 |
| do_query | 4,963 | 0.009 |
| req_update | 620 | 3.195 |
| update_remote | 620 | 4.196 |
| wait_channel_lock | 930 | 0.007 |
| wait_chunk_lock | 930 | 0.006 |

### 09-smallfile-read

| stage | ops/s | mean ms |
|---|---:|---:|
| req_read | 5,922 | 0.252 |
| aio_enqueue | 5,922 | 0.007 |
| wait_aio | 5,921 | 0.240 |
| io_collect | 5,922 | 0.007 |
| io_getevents | 5,922 | 0.168 |
| io_submit | 5,922 | 0.018 |
| read_prepare_buffer | 5,922 | 0.000 |
| read_prepare_target | 5,922 | 0.002 |
| wait_aio_and_post | 5,922 | 0.241 |
