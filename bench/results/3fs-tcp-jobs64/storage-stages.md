# Storage-service stage latency per fio test: 3fs-tcp-jobs64

Mean milliseconds per operation inside the storage services (all nodes, weighted by count),
and operations per second summed over the nodes. A write passes through `req_write` on the
head of its chain only; `do_update`/`engine_*` run once per replica.

### 01-seq-write-1M

| stage | ops/s | mean ms |
|---|---:|---:|
| req_write | 74 | 32.724 |
| reliable_update | 575 | 7.184 |
| do_update | 575 | 1.146 |
| engine_update | 575 | 1.017 |
| reliable_forward | 575 | 5.065 |
| do_commit | 575 | 0.762 |
| engine_commit | 576 | 0.672 |
| do_query | 941 | 0.233 |
| do_remove | 143 | 6.582 |
| remove_range | 939 | 1.245 |
| req_remove_chunks | 59 | 19.929 |
| req_update | 358 | 2.254 |
| update_remote | 218 | 13.386 |
| wait_channel_lock | 576 | 0.008 |
| wait_chunk_lock | 576 | 0.006 |

### 02-seq-read-1M

| stage | ops/s | mean ms |
|---|---:|---:|
| req_read | 1,271 | 0.781 |
| aio_enqueue | 1,271 | 0.007 |
| wait_aio | 1,271 | 0.632 |
| io_collect | 1,271 | 0.010 |
| io_getevents | 1,271 | 0.494 |
| io_submit | 1,271 | 0.046 |
| read_prepare_buffer | 1,271 | 0.001 |
| read_prepare_target | 1,271 | 0.002 |
| wait_aio_and_post | 1,271 | 0.768 |

### 03-rand-write-4k

| stage | ops/s | mean ms |
|---|---:|---:|
| req_write | 610 | 11.491 |
| reliable_update | 1,221 | 7.302 |
| do_update | 1,221 | 2.254 |
| engine_update | 1,221 | 2.147 |
| reliable_forward | 1,221 | 4.177 |
| do_commit | 1,221 | 0.823 |
| engine_commit | 1,221 | 0.722 |
| req_update | 610 | 3.135 |
| update_remote | 610 | 8.352 |
| wait_channel_lock | 1,221 | 0.005 |
| wait_chunk_lock | 1,221 | 0.006 |

### 04-rand-read-4k

| stage | ops/s | mean ms |
|---|---:|---:|
| req_read | 11,156 | 0.197 |
| aio_enqueue | 11,156 | 0.006 |
| wait_aio | 11,156 | 0.187 |
| io_collect | 11,156 | 0.004 |
| io_getevents | 11,156 | 0.143 |
| io_submit | 11,156 | 0.012 |
| read_prepare_buffer | 11,156 | 0.000 |
| read_prepare_target | 11,156 | 0.001 |
| wait_aio_and_post | 11,156 | 0.188 |

### 05-mixed-70r30w-4k

| stage | ops/s | mean ms |
|---|---:|---:|
| req_write | 641 | 11.077 |
| reliable_update | 1,281 | 7.026 |
| do_update | 1,281 | 2.159 |
| engine_update | 1,281 | 2.060 |
| reliable_forward | 1,281 | 4.050 |
| do_commit | 1,281 | 0.772 |
| engine_commit | 1,281 | 0.680 |
| req_read | 975 | 0.285 |
| aio_enqueue | 975 | 0.008 |
| wait_aio | 975 | 0.273 |
| io_collect | 975 | 0.006 |
| io_getevents | 975 | 0.180 |
| io_submit | 975 | 0.023 |
| read_prepare_buffer | 975 | 0.000 |
| read_prepare_target | 975 | 0.002 |
| req_update | 641 | 2.994 |
| update_remote | 641 | 8.099 |
| wait_aio_and_post | 975 | 0.274 |
| wait_channel_lock | 1,281 | 0.005 |
| wait_chunk_lock | 1,281 | 0.005 |

### 06-rand-write-4k-qd1

| stage | ops/s | mean ms |
|---|---:|---:|
| req_write | 58 | 14.662 |
| reliable_update | 116 | 9.162 |
| do_update | 116 | 2.575 |
| engine_update | 116 | 2.436 |
| reliable_forward | 116 | 5.424 |
| do_commit | 116 | 1.080 |
| engine_commit | 116 | 0.936 |
| req_update | 58 | 3.702 |
| update_remote | 58 | 10.842 |
| wait_channel_lock | 116 | 0.011 |
| wait_chunk_lock | 116 | 0.007 |

### 07-rand-read-4k-qd1

| stage | ops/s | mean ms |
|---|---:|---:|
| req_read | 402 | 0.393 |
| aio_enqueue | 401 | 0.009 |
| wait_aio | 402 | 0.379 |
| io_collect | 401 | 0.008 |
| io_getevents | 402 | 0.239 |
| io_submit | 402 | 0.033 |
| read_prepare_buffer | 402 | 0.001 |
| read_prepare_target | 401 | 0.002 |
| wait_aio_and_post | 402 | 0.380 |

### 08-smallfile-create

| stage | ops/s | mean ms |
|---|---:|---:|
| req_write | 302 | 7.712 |
| reliable_update | 604 | 4.713 |
| do_update | 604 | 0.966 |
| engine_update | 604 | 0.856 |
| reliable_forward | 604 | 2.915 |
| do_commit | 604 | 0.787 |
| engine_commit | 604 | 0.680 |
| do_query | 4,834 | 0.011 |
| req_update | 302 | 1.738 |
| update_remote | 302 | 5.827 |
| wait_channel_lock | 604 | 0.006 |
| wait_chunk_lock | 604 | 0.006 |
