# Storage-service stage latency per fio test: 3fs-tcp-inline-wide-conn8-1copy-jobs64

Mean milliseconds per operation inside the storage services (all nodes, weighted by count),
and operations per second summed over the nodes. A write passes through `req_write` on the
head of its chain only; `do_update`/`engine_*` run once per replica.

### 01-seq-write-1M

| stage | ops/s | mean ms |
|---|---:|---:|
| req_write | 4,623 | 2.801 |
| reliable_update | 4,624 | 2.682 |
| do_update | 4,623 | 1.565 |
| engine_update | 4,623 | 1.413 |
| reliable_forward | 4,623 | 0.001 |
| do_commit | 4,623 | 0.707 |
| engine_commit | 4,623 | 0.641 |
| wait_channel_lock | 4,623 | 0.006 |
| wait_chunk_lock | 4,623 | 0.005 |

### 02-seq-read-1M

| stage | ops/s | mean ms |
|---|---:|---:|
| req_read | 7,223 | 0.853 |
| aio_enqueue | 7,223 | 0.006 |
| wait_aio | 7,223 | 0.721 |
| io_collect | 7,223 | 0.006 |
| io_getevents | 7,223 | 0.622 |
| io_submit | 7,223 | 0.044 |
| read_prepare_buffer | 7,223 | 0.000 |
| read_prepare_target | 7,223 | 0.002 |
| wait_aio_and_post | 7,223 | 0.843 |

### 03-rand-write-4k

| stage | ops/s | mean ms |
|---|---:|---:|
| req_write | 8,266 | 3.022 |
| reliable_update | 8,266 | 3.015 |
| do_update | 8,266 | 2.214 |
| engine_update | 8,266 | 2.155 |
| reliable_forward | 8,266 | 0.001 |
| do_commit | 8,266 | 0.759 |
| engine_commit | 8,266 | 0.701 |
| wait_channel_lock | 8,266 | 0.003 |
| wait_chunk_lock | 8,266 | 0.003 |

### 04-rand-read-4k

| stage | ops/s | mean ms |
|---|---:|---:|
| req_read | 33,604 | 0.165 |
| aio_enqueue | 33,604 | 0.005 |
| wait_aio | 33,604 | 0.157 |
| io_collect | 33,604 | 0.002 |
| io_getevents | 33,603 | 0.124 |
| io_submit | 33,604 | 0.009 |
| read_prepare_buffer | 33,603 | 0.000 |
| read_prepare_target | 33,603 | 0.001 |
| wait_aio_and_post | 33,604 | 0.158 |

### 05-mixed-70r30w-4k

| stage | ops/s | mean ms |
|---|---:|---:|
| req_write | 5,330 | 2.831 |
| reliable_update | 5,329 | 2.824 |
| do_update | 5,330 | 2.094 |
| engine_update | 5,330 | 2.038 |
| reliable_forward | 5,330 | 0.001 |
| do_commit | 5,330 | 0.690 |
| engine_commit | 5,330 | 0.639 |
| req_read | 12,444 | 0.209 |
| aio_enqueue | 12,444 | 0.006 |
| wait_aio | 12,444 | 0.200 |
| io_collect | 12,444 | 0.003 |
| io_getevents | 12,444 | 0.158 |
| io_submit | 12,444 | 0.011 |
| read_prepare_buffer | 12,444 | 0.000 |
| read_prepare_target | 12,444 | 0.001 |
| wait_aio_and_post | 12,445 | 0.201 |
| wait_channel_lock | 5,330 | 0.003 |
| wait_chunk_lock | 5,330 | 0.003 |

### 06-rand-write-4k-qd1

| stage | ops/s | mean ms |
|---|---:|---:|
| req_write | 202 | 3.470 |
| reliable_update | 309 | 2.829 |
| do_update | 309 | 1.929 |
| engine_update | 309 | 1.808 |
| reliable_forward | 309 | 0.001 |
| do_commit | 309 | 0.835 |
| engine_commit | 309 | 0.724 |
| do_query | 1,703 | 0.041 |
| do_remove | 106 | 1.697 |
| remove_range | 1,703 | 0.149 |
| req_remove_chunks | 319 | 0.799 |
| wait_channel_lock | 309 | 0.015 |
| wait_chunk_lock | 309 | 0.008 |

### 07-rand-read-4k-qd1

| stage | ops/s | mean ms |
|---|---:|---:|
| reliable_update | 326 | 1.669 |
| do_update | 326 | 0.851 |
| engine_update | 326 | 0.744 |
| reliable_forward | 326 | 0.003 |
| do_commit | 326 | 0.733 |
| engine_commit | 326 | 0.644 |
| req_read | 645 | 0.404 |
| aio_enqueue | 644 | 0.011 |
| wait_aio | 645 | 0.387 |
| do_query | 5,218 | 0.026 |
| do_remove | 326 | 1.729 |
| io_collect | 644 | 0.007 |
| io_getevents | 645 | 0.239 |
| io_submit | 644 | 0.033 |
| read_prepare_buffer | 645 | 0.001 |
| read_prepare_target | 644 | 0.003 |
| remove_range | 5,217 | 0.137 |
| req_remove_chunks | 978 | 0.731 |
| wait_aio_and_post | 644 | 0.388 |
| wait_channel_lock | 326 | 0.029 |
| wait_chunk_lock | 326 | 0.013 |

### 08-smallfile-create

| stage | ops/s | mean ms |
|---|---:|---:|
| req_write | 314 | 1.973 |
| reliable_update | 314 | 1.957 |
| do_update | 314 | 1.118 |
| engine_update | 314 | 0.978 |
| reliable_forward | 314 | 0.001 |
| do_commit | 314 | 0.783 |
| engine_commit | 314 | 0.665 |
| do_query | 5,020 | 0.018 |
| wait_channel_lock | 314 | 0.009 |
| wait_chunk_lock | 314 | 0.008 |
