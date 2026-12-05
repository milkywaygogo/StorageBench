# Storage-service stage latency per fio test: 3fs-tcp-inline-wide

Mean milliseconds per operation inside the storage services (all nodes, weighted by count),
and operations per second summed over the nodes. A write passes through `req_write` on the
head of its chain only; `do_update`/`engine_*` run once per replica.

### 01-seq-write-1M

| stage | ops/s | mean ms |
|---|---:|---:|
| req_write | 489 | 11.894 |
| reliable_update | 1,467 | 7.165 |
| do_update | 1,468 | 1.464 |
| engine_update | 1,468 | 1.300 |
| reliable_forward | 1,468 | 4.746 |
| do_commit | 1,468 | 0.651 |
| engine_commit | 1,468 | 0.557 |
| req_update | 978 | 4.947 |
| update_remote | 978 | 7.041 |
| wait_channel_lock | 1,468 | 0.006 |
| wait_chunk_lock | 1,468 | 0.005 |

### 02-seq-read-1M

| stage | ops/s | mean ms |
|---|---:|---:|
| req_read | 3,115 | 0.869 |
| aio_enqueue | 3,116 | 0.008 |
| wait_aio | 3,115 | 0.732 |
| io_collect | 3,116 | 0.008 |
| io_getevents | 3,115 | 0.584 |
| io_submit | 3,116 | 0.059 |
| read_prepare_buffer | 3,115 | 0.001 |
| read_prepare_target | 3,115 | 0.002 |
| wait_aio_and_post | 3,116 | 0.857 |

### 03-rand-write-4k

| stage | ops/s | mean ms |
|---|---:|---:|
| req_write | 2,740 | 10.438 |
| reliable_update | 8,219 | 6.756 |
| do_update | 8,220 | 2.204 |
| engine_update | 8,220 | 2.151 |
| reliable_forward | 8,219 | 3.786 |
| do_commit | 8,220 | 0.722 |
| engine_commit | 8,220 | 0.667 |
| req_update | 5,480 | 4.926 |
| update_remote | 5,480 | 5.677 |
| wait_channel_lock | 8,220 | 0.003 |
| wait_chunk_lock | 8,220 | 0.004 |

### 04-rand-read-4k

| stage | ops/s | mean ms |
|---|---:|---:|
| req_read | 32,158 | 0.159 |
| aio_enqueue | 32,158 | 0.004 |
| wait_aio | 32,158 | 0.152 |
| io_collect | 32,158 | 0.002 |
| io_getevents | 32,157 | 0.120 |
| io_submit | 32,160 | 0.008 |
| read_prepare_buffer | 32,156 | 0.000 |
| read_prepare_target | 32,157 | 0.001 |
| wait_aio_and_post | 32,160 | 0.152 |

### 05-mixed-70r30w-4k

| stage | ops/s | mean ms |
|---|---:|---:|
| req_write | 2,329 | 10.089 |
| reliable_update | 6,983 | 6.532 |
| do_update | 6,984 | 2.134 |
| engine_update | 6,984 | 2.081 |
| reliable_forward | 6,983 | 3.677 |
| do_commit | 6,983 | 0.679 |
| engine_commit | 6,984 | 0.625 |
| req_read | 5,431 | 0.237 |
| aio_enqueue | 5,431 | 0.006 |
| wait_aio | 5,431 | 0.227 |
| io_collect | 5,431 | 0.004 |
| io_getevents | 5,431 | 0.175 |
| io_submit | 5,431 | 0.013 |
| read_prepare_buffer | 5,430 | 0.000 |
| read_prepare_target | 5,431 | 0.001 |
| req_update | 4,655 | 4.764 |
| update_remote | 4,656 | 5.512 |
| wait_aio_and_post | 5,431 | 0.228 |
| wait_channel_lock | 6,984 | 0.003 |
| wait_chunk_lock | 6,984 | 0.004 |

### 06-rand-write-4k-qd1

| stage | ops/s | mean ms |
|---|---:|---:|
| req_write | 60 | 14.210 |
| reliable_update | 181 | 8.919 |
| do_update | 181 | 2.640 |
| engine_update | 181 | 2.491 |
| reliable_forward | 181 | 5.230 |
| do_commit | 181 | 0.972 |
| engine_commit | 181 | 0.830 |
| req_update | 121 | 6.300 |
| update_remote | 121 | 7.842 |
| wait_channel_lock | 181 | 0.009 |
| wait_chunk_lock | 181 | 0.008 |

### 07-rand-read-4k-qd1

| stage | ops/s | mean ms |
|---|---:|---:|
| req_read | 635 | 0.403 |
| aio_enqueue | 635 | 0.009 |
| wait_aio | 635 | 0.388 |
| io_collect | 635 | 0.009 |
| io_getevents | 635 | 0.242 |
| io_submit | 635 | 0.033 |
| read_prepare_buffer | 635 | 0.001 |
| read_prepare_target | 635 | 0.002 |
| wait_aio_and_post | 635 | 0.389 |

### 08-smallfile-create

| stage | ops/s | mean ms |
|---|---:|---:|
| req_write | 306 | 7.348 |
| reliable_update | 917 | 4.596 |
| do_update | 917 | 1.002 |
| engine_update | 917 | 0.889 |
| reliable_forward | 917 | 2.751 |
| do_commit | 917 | 0.796 |
| engine_commit | 917 | 0.681 |
| do_query | 4,892 | 0.009 |
| req_update | 611 | 3.238 |
| update_remote | 611 | 4.124 |
| wait_channel_lock | 917 | 0.007 |
| wait_chunk_lock | 917 | 0.007 |

### 09-smallfile-read

| stage | ops/s | mean ms |
|---|---:|---:|
| req_read | 5,268 | 0.238 |
| aio_enqueue | 5,267 | 0.007 |
| wait_aio | 5,268 | 0.227 |
| io_collect | 5,267 | 0.008 |
| io_getevents | 5,268 | 0.158 |
| io_submit | 5,265 | 0.016 |
| read_prepare_buffer | 5,269 | 0.000 |
| read_prepare_target | 5,268 | 0.002 |
| wait_aio_and_post | 5,266 | 0.228 |
