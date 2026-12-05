# Storage-service stage latency per fio test: 3fs-tcp-rma

Mean milliseconds per operation inside the storage services (all nodes, weighted by count),
and operations per second summed over the nodes. A write passes through `req_write` on the
head of its chain only; `do_update`/`engine_*` run once per replica.

### 01-seq-write-1M

| stage | ops/s | mean ms |
|---|---:|---:|
| req_write | 429 | 16.145 |
| reliable_update | 1,286 | 10.296 |
| do_update | 1,286 | 3.999 |
| engine_update | 1,286 | 1.272 |
| reliable_forward | 1,286 | 5.602 |
| do_commit | 1,286 | 0.651 |
| engine_commit | 1,286 | 0.559 |
| req_update | 858 | 7.385 |
| update_remote | 858 | 8.400 |
| wait_channel_lock | 1,286 | 0.005 |
| wait_chunk_lock | 1,286 | 0.004 |
| write_wait_post | 1,286 | 2.628 |
| write_wait_sem | 1,286 | 0.000 |

### 02-seq-read-1M

| stage | ops/s | mean ms |
|---|---:|---:|
| req_read | 2,391 | 4.159 |
| aio_enqueue | 2,391 | 0.009 |
| wait_aio | 2,391 | 0.821 |
| wait_post | 2,391 | 3.318 |
| io_collect | 2,391 | 0.011 |
| io_getevents | 2,391 | 0.635 |
| io_submit | 2,391 | 0.070 |
| read_prepare_buffer | 2,391 | 0.001 |
| read_prepare_target | 2,391 | 0.003 |
| wait_aio_and_post | 2,391 | 4.144 |
| wait_batch | 2,391 | 0.001 |
| wait_sem | 2,391 | 0.000 |

### 03-rand-write-4k

| stage | ops/s | mean ms |
|---|---:|---:|
| req_write | 484 | 14.881 |
| reliable_update | 1,452 | 9.589 |
| do_update | 1,452 | 3.394 |
| engine_update | 1,452 | 2.323 |
| reliable_forward | 1,452 | 5.268 |
| do_commit | 1,452 | 0.875 |
| engine_commit | 1,452 | 0.769 |
| req_update | 968 | 6.963 |
| update_remote | 968 | 7.900 |
| wait_channel_lock | 1,452 | 0.007 |
| wait_chunk_lock | 1,452 | 0.006 |
| write_wait_post | 1,452 | 0.953 |
| write_wait_sem | 1,452 | 0.001 |

### 04-rand-read-4k

| stage | ops/s | mean ms |
|---|---:|---:|
| req_read | 10,184 | 0.954 |
| aio_enqueue | 10,184 | 0.006 |
| wait_aio | 10,183 | 0.193 |
| wait_post | 10,184 | 0.748 |
| io_collect | 10,184 | 0.003 |
| io_getevents | 10,184 | 0.149 |
| io_submit | 10,184 | 0.013 |
| read_prepare_buffer | 10,184 | 0.000 |
| read_prepare_target | 10,183 | 0.002 |
| wait_aio_and_post | 10,184 | 0.945 |
| wait_batch | 10,184 | 0.001 |
| wait_sem | 10,184 | 0.000 |

### 05-mixed-70r30w-4k

| stage | ops/s | mean ms |
|---|---:|---:|
| req_write | 537 | 13.532 |
| reliable_update | 1,612 | 8.727 |
| do_update | 1,612 | 3.114 |
| engine_update | 1,612 | 2.135 |
| reliable_forward | 1,612 | 4.792 |
| do_commit | 1,612 | 0.779 |
| engine_commit | 1,612 | 0.693 |
| req_read | 1,234 | 1.083 |
| aio_enqueue | 1,234 | 0.008 |
| wait_aio | 1,234 | 0.279 |
| wait_post | 1,234 | 0.786 |
| io_collect | 1,234 | 0.008 |
| io_getevents | 1,234 | 0.185 |
| io_submit | 1,234 | 0.024 |
| read_prepare_buffer | 1,234 | 0.001 |
| read_prepare_target | 1,234 | 0.002 |
| req_update | 1,074 | 6.340 |
| update_remote | 1,075 | 7.186 |
| wait_aio_and_post | 1,234 | 1.070 |
| wait_batch | 1,234 | 0.001 |
| wait_channel_lock | 1,612 | 0.005 |
| wait_chunk_lock | 1,612 | 0.005 |
| wait_sem | 1,234 | 0.000 |
| write_wait_post | 1,612 | 0.888 |
| write_wait_sem | 1,612 | 0.000 |

### 06-rand-write-4k-qd1

| stage | ops/s | mean ms |
|---|---:|---:|
| req_write | 49 | 18.077 |
| reliable_update | 146 | 11.502 |
| do_update | 146 | 3.922 |
| engine_update | 146 | 2.497 |
| reliable_forward | 146 | 6.558 |
| do_commit | 146 | 0.960 |
| engine_commit | 146 | 0.816 |
| req_update | 97 | 8.239 |
| update_remote | 97 | 9.829 |
| wait_channel_lock | 146 | 0.010 |
| wait_chunk_lock | 146 | 0.009 |
| write_wait_post | 146 | 1.266 |
| write_wait_sem | 146 | 0.001 |

### 07-rand-read-4k-qd1

| stage | ops/s | mean ms |
|---|---:|---:|
| req_read | 392 | 1.314 |
| aio_enqueue | 392 | 0.011 |
| wait_aio | 392 | 0.411 |
| wait_post | 392 | 0.882 |
| io_collect | 392 | 0.012 |
| io_getevents | 392 | 0.251 |
| io_submit | 392 | 0.034 |
| read_prepare_buffer | 392 | 0.001 |
| read_prepare_target | 392 | 0.003 |
| wait_aio_and_post | 392 | 1.298 |
| wait_batch | 392 | 0.001 |
| wait_sem | 392 | 0.000 |

### 08-smallfile-create

| stage | ops/s | mean ms |
|---|---:|---:|
| req_write | 297 | 9.977 |
| reliable_update | 891 | 6.295 |
| do_update | 891 | 1.952 |
| engine_update | 891 | 0.880 |
| reliable_forward | 891 | 3.567 |
| do_commit | 891 | 0.734 |
| engine_commit | 891 | 0.628 |
| do_query | 4,751 | 0.009 |
| req_update | 594 | 4.472 |
| update_remote | 594 | 5.347 |
| wait_channel_lock | 891 | 0.006 |
| wait_chunk_lock | 891 | 0.006 |
| write_wait_post | 891 | 0.954 |
| write_wait_sem | 891 | 0.000 |

### 09-smallfile-read

| stage | ops/s | mean ms |
|---|---:|---:|
| req_read | 3,367 | 1.096 |
| aio_enqueue | 3,367 | 0.009 |
| wait_aio | 3,367 | 0.296 |
| wait_post | 3,367 | 0.783 |
| io_collect | 3,367 | 0.010 |
| io_getevents | 3,367 | 0.194 |
| io_submit | 3,367 | 0.025 |
| read_prepare_buffer | 3,367 | 0.001 |
| read_prepare_target | 3,367 | 0.002 |
| wait_aio_and_post | 3,367 | 1.083 |
| wait_batch | 3,367 | 0.001 |
| wait_sem | 3,367 | 0.000 |
