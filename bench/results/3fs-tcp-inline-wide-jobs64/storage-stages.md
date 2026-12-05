# Storage-service stage latency per fio test: 3fs-tcp-inline-wide-jobs64

Mean milliseconds per operation inside the storage services (all nodes, weighted by count),
and operations per second summed over the nodes. A write passes through `req_write` on the
head of its chain only; `do_update`/`engine_*` run once per replica.

### 01-seq-write-1M

| stage | ops/s | mean ms |
|---|---:|---:|
| req_write | 1,016 | 18.850 |
| reliable_update | 3,047 | 11.732 |
| do_update | 3,046 | 1.506 |
| engine_update | 3,047 | 1.346 |
| reliable_forward | 3,047 | 9.159 |
| do_commit | 3,047 | 0.648 |
| engine_commit | 3,047 | 0.571 |
| do_query | 7 | 0.013 |
| req_update | 2,031 | 8.364 |
| update_remote | 2,031 | 13.602 |
| wait_channel_lock | 3,046 | 0.006 |
| wait_chunk_lock | 3,046 | 0.005 |

### 02-seq-read-1M

| stage | ops/s | mean ms |
|---|---:|---:|
| req_read | 3,220 | 0.837 |
| aio_enqueue | 3,220 | 0.008 |
| wait_aio | 3,220 | 0.702 |
| io_collect | 3,220 | 0.011 |
| io_getevents | 3,220 | 0.571 |
| io_submit | 3,220 | 0.055 |
| read_prepare_buffer | 3,220 | 0.001 |
| read_prepare_target | 3,220 | 0.002 |
| wait_aio_and_post | 3,220 | 0.824 |

### 03-rand-write-4k

| stage | ops/s | mean ms |
|---|---:|---:|
| req_write | 2,718 | 10.490 |
| reliable_update | 8,155 | 6.783 |
| do_update | 8,155 | 2.227 |
| engine_update | 8,155 | 2.166 |
| reliable_forward | 8,155 | 3.797 |
| do_commit | 8,155 | 0.718 |
| engine_commit | 8,155 | 0.657 |
| req_update | 5,437 | 4.941 |
| update_remote | 5,437 | 5.693 |
| wait_channel_lock | 8,155 | 0.003 |
| wait_chunk_lock | 8,155 | 0.003 |

### 04-rand-read-4k

| stage | ops/s | mean ms |
|---|---:|---:|
| req_read | 31,861 | 0.159 |
| aio_enqueue | 31,861 | 0.004 |
| wait_aio | 31,861 | 0.152 |
| io_collect | 31,861 | 0.003 |
| io_getevents | 31,861 | 0.120 |
| io_submit | 31,862 | 0.008 |
| read_prepare_buffer | 31,860 | 0.000 |
| read_prepare_target | 31,861 | 0.001 |
| wait_aio_and_post | 31,862 | 0.152 |

### 05-mixed-70r30w-4k

| stage | ops/s | mean ms |
|---|---:|---:|
| req_write | 2,290 | 10.321 |
| reliable_update | 7,877 | 6.320 |
| do_update | 7,878 | 1.989 |
| engine_update | 7,878 | 1.928 |
| reliable_forward | 7,877 | 3.571 |
| do_commit | 7,877 | 0.713 |
| engine_commit | 7,878 | 0.653 |
| req_read | 5,329 | 0.229 |
| aio_enqueue | 5,329 | 0.005 |
| wait_aio | 5,329 | 0.221 |
| do_query | 5,378 | 0.023 |
| do_remove | 336 | 6.114 |
| io_collect | 5,329 | 0.004 |
| io_getevents | 5,329 | 0.172 |
| io_submit | 5,329 | 0.013 |
| read_prepare_buffer | 5,329 | 0.000 |
| read_prepare_target | 5,329 | 0.001 |
| remove_range | 5,379 | 0.408 |
| req_remove_chunks | 336 | 6.526 |
| req_update | 5,252 | 4.602 |
| update_remote | 5,251 | 5.354 |
| wait_aio_and_post | 5,329 | 0.222 |
| wait_channel_lock | 7,878 | 0.004 |
| wait_chunk_lock | 7,879 | 0.004 |

### 06-rand-write-4k-qd1

| stage | ops/s | mean ms |
|---|---:|---:|
| req_write | 66 | 12.863 |
| reliable_update | 1,077 | 5.233 |
| do_update | 1,077 | 1.203 |
| engine_update | 1,077 | 1.090 |
| reliable_forward | 1,076 | 3.108 |
| do_commit | 1,077 | 0.853 |
| engine_commit | 1,077 | 0.755 |
| do_query | 4,684 | 0.041 |
| do_remove | 293 | 7.279 |
| remove_range | 4,687 | 0.499 |
| req_remove_chunks | 293 | 7.989 |
| req_update | 718 | 3.739 |
| update_remote | 718 | 4.659 |
| wait_channel_lock | 1,077 | 0.015 |
| wait_chunk_lock | 1,076 | 0.009 |

### 07-rand-read-4k-qd1

| stage | ops/s | mean ms |
|---|---:|---:|
| reliable_update | 847 | 4.716 |
| do_update | 847 | 0.945 |
| engine_update | 847 | 0.831 |
| reliable_forward | 847 | 2.840 |
| do_commit | 847 | 0.859 |
| engine_commit | 847 | 0.761 |
| req_read | 660 | 0.360 |
| aio_enqueue | 660 | 0.009 |
| wait_aio | 660 | 0.346 |
| do_query | 4,514 | 0.066 |
| do_remove | 282 | 7.480 |
| io_collect | 660 | 0.009 |
| io_getevents | 660 | 0.216 |
| io_submit | 660 | 0.030 |
| read_prepare_buffer | 660 | 0.001 |
| read_prepare_target | 660 | 0.002 |
| remove_range | 4,513 | 0.537 |
| req_remove_chunks | 282 | 8.596 |
| req_update | 565 | 3.384 |
| update_remote | 564 | 4.259 |
| wait_aio_and_post | 660 | 0.347 |
| wait_channel_lock | 847 | 0.018 |
| wait_chunk_lock | 847 | 0.010 |

### 08-smallfile-create

| stage | ops/s | mean ms |
|---|---:|---:|
| req_write | 301 | 7.015 |
| reliable_update | 904 | 4.328 |
| do_update | 904 | 0.956 |
| engine_update | 904 | 0.853 |
| reliable_forward | 903 | 2.585 |
| do_commit | 903 | 0.741 |
| engine_commit | 904 | 0.639 |
| do_query | 4,819 | 0.011 |
| req_update | 602 | 3.004 |
| update_remote | 602 | 3.874 |
| wait_channel_lock | 904 | 0.007 |
| wait_chunk_lock | 904 | 0.006 |
