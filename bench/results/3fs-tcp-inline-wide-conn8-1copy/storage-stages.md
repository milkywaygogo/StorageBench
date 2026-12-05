# Storage-service stage latency per fio test: 3fs-tcp-inline-wide-conn8-1copy

Mean milliseconds per operation inside the storage services (all nodes, weighted by count),
and operations per second summed over the nodes. A write passes through `req_write` on the
head of its chain only; `do_update`/`engine_*` run once per replica.

### 01-seq-write-1M

| stage | ops/s | mean ms |
|---|---:|---:|
| req_write | 1,377 | 2.528 |
| reliable_update | 1,377 | 2.424 |
| do_update | 1,377 | 1.470 |
| engine_update | 1,377 | 1.305 |
| reliable_forward | 1,377 | 0.001 |
| do_commit | 1,377 | 0.640 |
| engine_commit | 1,377 | 0.540 |
| wait_channel_lock | 1,376 | 0.007 |
| wait_chunk_lock | 1,376 | 0.004 |

### 02-seq-read-1M

| stage | ops/s | mean ms |
|---|---:|---:|
| req_read | 7,545 | 0.709 |
| aio_enqueue | 7,545 | 0.006 |
| wait_aio | 7,545 | 0.577 |
| io_collect | 7,545 | 0.004 |
| io_getevents | 7,544 | 0.481 |
| io_submit | 7,545 | 0.044 |
| read_prepare_buffer | 7,545 | 0.000 |
| read_prepare_target | 7,545 | 0.002 |
| wait_aio_and_post | 7,545 | 0.698 |

### 03-rand-write-4k

| stage | ops/s | mean ms |
|---|---:|---:|
| req_write | 8,491 | 2.921 |
| reliable_update | 8,490 | 2.914 |
| do_update | 8,490 | 2.155 |
| engine_update | 8,490 | 2.103 |
| reliable_forward | 8,490 | 0.001 |
| do_commit | 8,490 | 0.719 |
| engine_commit | 8,490 | 0.670 |
| wait_channel_lock | 8,490 | 0.003 |
| wait_chunk_lock | 8,490 | 0.004 |

### 04-rand-read-4k

| stage | ops/s | mean ms |
|---|---:|---:|
| req_read | 33,835 | 0.165 |
| aio_enqueue | 33,835 | 0.005 |
| wait_aio | 33,835 | 0.157 |
| io_collect | 33,835 | 0.002 |
| io_getevents | 33,835 | 0.124 |
| io_submit | 33,836 | 0.009 |
| read_prepare_buffer | 33,835 | 0.000 |
| read_prepare_target | 33,835 | 0.001 |
| wait_aio_and_post | 33,836 | 0.158 |

### 05-mixed-70r30w-4k

| stage | ops/s | mean ms |
|---|---:|---:|
| req_write | 5,377 | 2.818 |
| reliable_update | 5,377 | 2.810 |
| do_update | 5,377 | 2.086 |
| engine_update | 5,377 | 2.030 |
| reliable_forward | 5,377 | 0.001 |
| do_commit | 5,377 | 0.683 |
| engine_commit | 5,377 | 0.632 |
| req_read | 12,524 | 0.201 |
| aio_enqueue | 12,524 | 0.005 |
| wait_aio | 12,524 | 0.193 |
| io_collect | 12,524 | 0.003 |
| io_getevents | 12,523 | 0.155 |
| io_submit | 12,523 | 0.011 |
| read_prepare_buffer | 12,523 | 0.000 |
| read_prepare_target | 12,523 | 0.001 |
| wait_aio_and_post | 12,523 | 0.193 |
| wait_channel_lock | 5,377 | 0.003 |
| wait_chunk_lock | 5,377 | 0.004 |

### 06-rand-write-4k-qd1

| stage | ops/s | mean ms |
|---|---:|---:|
| req_write | 209 | 3.306 |
| reliable_update | 209 | 3.288 |
| do_update | 209 | 2.432 |
| engine_update | 209 | 2.316 |
| reliable_forward | 209 | 0.001 |
| do_commit | 209 | 0.801 |
| engine_commit | 209 | 0.698 |
| wait_channel_lock | 209 | 0.010 |
| wait_chunk_lock | 209 | 0.008 |

### 07-rand-read-4k-qd1

| stage | ops/s | mean ms |
|---|---:|---:|
| req_read | 593 | 0.433 |
| aio_enqueue | 593 | 0.011 |
| wait_aio | 593 | 0.417 |
| io_collect | 593 | 0.009 |
| io_getevents | 593 | 0.255 |
| io_submit | 593 | 0.035 |
| read_prepare_buffer | 593 | 0.001 |
| read_prepare_target | 593 | 0.003 |
| wait_aio_and_post | 593 | 0.418 |

### 08-smallfile-create

| stage | ops/s | mean ms |
|---|---:|---:|
| req_write | 302 | 1.963 |
| reliable_update | 302 | 1.946 |
| do_update | 302 | 1.165 |
| engine_update | 302 | 1.027 |
| reliable_forward | 302 | 0.001 |
| do_commit | 302 | 0.726 |
| engine_commit | 302 | 0.622 |
| do_query | 4,834 | 0.011 |
| wait_channel_lock | 302 | 0.009 |
| wait_chunk_lock | 302 | 0.008 |

### 09-smallfile-read

| stage | ops/s | mean ms |
|---|---:|---:|
| req_read | 4,706 | 0.282 |
| aio_enqueue | 4,705 | 0.008 |
| wait_aio | 4,706 | 0.269 |
| io_collect | 4,705 | 0.006 |
| io_getevents | 4,706 | 0.183 |
| io_submit | 4,704 | 0.020 |
| read_prepare_buffer | 4,707 | 0.000 |
| read_prepare_target | 4,706 | 0.002 |
| wait_aio_and_post | 4,704 | 0.270 |
