# Storage-service stage latency per fio test: 3fs-tcp

Mean milliseconds per operation inside the storage services (all nodes, weighted by count),
and operations per second summed over the nodes. A write passes through `req_write` on the
head of its chain only; `do_update`/`engine_*` run once per replica.

### 01-seq-write-1M

| stage | ops/s | mean ms |
|---|---:|---:|
| reliable_update | 755 | 6.530 |
| do_update | 755 | 1.229 |
| engine_update | 755 | 1.085 |
| reliable_forward | 755 | 4.322 |
| do_commit | 755 | 0.779 |
| engine_commit | 755 | 0.683 |
| req_update | 755 | 6.590 |
| update_remote | 378 | 8.588 |
| wait_channel_lock | 755 | 0.007 |
| wait_chunk_lock | 755 | 0.005 |

### 02-seq-read-1M

| stage | ops/s | mean ms |
|---|---:|---:|
| req_read | 1,264 | 0.895 |
| aio_enqueue | 1,264 | 0.007 |
| wait_aio | 1,264 | 0.746 |
| io_collect | 1,264 | 0.007 |
| io_getevents | 1,264 | 0.603 |
| io_submit | 1,264 | 0.047 |
| read_prepare_buffer | 1,264 | 0.001 |
| read_prepare_target | 1,264 | 0.002 |
| wait_aio_and_post | 1,264 | 0.881 |

### 03-rand-write-4k

| stage | ops/s | mean ms |
|---|---:|---:|
| reliable_update | 1,217 | 5.373 |
| do_update | 1,217 | 2.330 |
| engine_update | 1,217 | 2.221 |
| reliable_forward | 1,217 | 2.202 |
| do_commit | 1,217 | 0.794 |
| engine_commit | 1,217 | 0.692 |
| req_update | 1,217 | 5.384 |
| update_remote | 608 | 4.400 |
| wait_channel_lock | 1,217 | 0.006 |
| wait_chunk_lock | 1,217 | 0.005 |

### 04-rand-read-4k

| stage | ops/s | mean ms |
|---|---:|---:|
| req_read | 10,967 | 0.169 |
| aio_enqueue | 10,967 | 0.005 |
| wait_aio | 10,967 | 0.161 |
| io_collect | 10,967 | 0.003 |
| io_getevents | 10,967 | 0.127 |
| io_submit | 10,967 | 0.009 |
| read_prepare_buffer | 10,967 | 0.000 |
| read_prepare_target | 10,967 | 0.001 |
| wait_aio_and_post | 10,967 | 0.162 |

### 05-mixed-70r30w-4k

| stage | ops/s | mean ms |
|---|---:|---:|
| reliable_update | 3,359 | 3.362 |
| do_update | 3,359 | 1.207 |
| engine_update | 3,360 | 1.155 |
| reliable_forward | 3,360 | 1.486 |
| do_commit | 3,359 | 0.631 |
| engine_commit | 3,360 | 0.580 |
| req_read | 1,033 | 0.259 |
| aio_enqueue | 1,034 | 0.007 |
| wait_aio | 1,033 | 0.248 |
| io_collect | 1,034 | 0.007 |
| io_getevents | 1,034 | 0.168 |
| io_submit | 1,034 | 0.018 |
| read_prepare_buffer | 1,034 | 0.000 |
| read_prepare_target | 1,033 | 0.002 |
| req_update | 3,360 | 3.370 |
| update_remote | 1,679 | 2.970 |
| wait_aio_and_post | 1,034 | 0.248 |
| wait_channel_lock | 3,360 | 0.004 |
| wait_chunk_lock | 3,360 | 0.004 |

### 06-rand-write-4k-qd1

| stage | ops/s | mean ms |
|---|---:|---:|
| reliable_update | 121 | 6.013 |
| do_update | 121 | 2.512 |
| engine_update | 121 | 2.406 |
| reliable_forward | 121 | 2.647 |
| do_commit | 121 | 0.803 |
| engine_commit | 121 | 0.691 |
| req_update | 121 | 6.030 |
| update_remote | 61 | 5.286 |
| wait_channel_lock | 121 | 0.010 |
| wait_chunk_lock | 121 | 0.008 |

### 07-rand-read-4k-qd1

| stage | ops/s | mean ms |
|---|---:|---:|
| req_read | 387 | 0.413 |
| aio_enqueue | 387 | 0.009 |
| wait_aio | 387 | 0.398 |
| io_collect | 387 | 0.011 |
| io_getevents | 387 | 0.241 |
| io_submit | 387 | 0.034 |
| read_prepare_buffer | 387 | 0.001 |
| read_prepare_target | 387 | 0.003 |
| wait_aio_and_post | 387 | 0.399 |

### 08-smallfile-create

| stage | ops/s | mean ms |
|---|---:|---:|
| reliable_update | 616 | 3.166 |
| do_update | 616 | 0.959 |
| engine_update | 616 | 0.856 |
| reliable_forward | 616 | 1.456 |
| do_commit | 616 | 0.713 |
| engine_commit | 616 | 0.611 |
| req_update | 616 | 3.177 |
| update_remote | 307 | 2.921 |
| wait_channel_lock | 616 | 0.006 |
| wait_chunk_lock | 616 | 0.006 |

### 09-smallfile-read

| stage | ops/s | mean ms |
|---|---:|---:|
| req_read | 2,956 | 0.268 |
| aio_enqueue | 2,956 | 0.007 |
| wait_aio | 2,956 | 0.257 |
| io_collect | 2,956 | 0.007 |
| io_getevents | 2,956 | 0.174 |
| io_submit | 2,956 | 0.020 |
| read_prepare_buffer | 2,956 | 0.000 |
| read_prepare_target | 2,956 | 0.002 |
| wait_aio_and_post | 2,956 | 0.258 |
