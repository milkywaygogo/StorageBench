# Storage-service stage latency per fio test: 3fs-tcp-inline-wide-conn8-jobs64

Mean milliseconds per operation inside the storage services (all nodes, weighted by count),
and operations per second summed over the nodes. A write passes through `req_write` on the
head of its chain only; `do_update`/`engine_*` run once per replica.

### 01-seq-write-1M

| stage | ops/s | mean ms |
|---|---:|---:|
| req_write | 1,745 | 13.933 |
| reliable_update | 5,236 | 8.389 |
| do_update | 5,235 | 1.638 |
| engine_update | 5,235 | 1.486 |
| reliable_forward | 5,235 | 5.529 |
| do_commit | 5,236 | 0.735 |
| engine_commit | 5,236 | 0.671 |
| do_query | 1 | 0.018 |
| req_update | 3,490 | 5.829 |
| update_remote | 3,491 | 8.142 |
| wait_channel_lock | 5,236 | 0.006 |
| wait_chunk_lock | 5,236 | 0.005 |

### 02-seq-read-1M

| stage | ops/s | mean ms |
|---|---:|---:|
| req_read | 7,673 | 0.765 |
| aio_enqueue | 7,673 | 0.006 |
| wait_aio | 7,673 | 0.638 |
| io_collect | 7,673 | 0.005 |
| io_getevents | 7,673 | 0.548 |
| io_submit | 7,672 | 0.041 |
| read_prepare_buffer | 7,673 | 0.001 |
| read_prepare_target | 7,673 | 0.002 |
| wait_aio_and_post | 7,672 | 0.755 |

### 03-rand-write-4k

| stage | ops/s | mean ms |
|---|---:|---:|
| req_write | 2,671 | 10.678 |
| reliable_update | 8,016 | 6.888 |
| do_update | 8,016 | 2.230 |
| engine_update | 8,016 | 2.171 |
| reliable_forward | 8,016 | 3.892 |
| do_commit | 8,016 | 0.726 |
| engine_commit | 8,016 | 0.667 |
| req_update | 5,344 | 5.003 |
| update_remote | 5,344 | 5.836 |
| wait_channel_lock | 8,016 | 0.003 |
| wait_chunk_lock | 8,015 | 0.003 |

### 04-rand-read-4k

| stage | ops/s | mean ms |
|---|---:|---:|
| req_read | 33,936 | 0.159 |
| aio_enqueue | 33,935 | 0.005 |
| wait_aio | 33,936 | 0.151 |
| io_collect | 33,935 | 0.002 |
| io_getevents | 33,936 | 0.119 |
| io_submit | 33,933 | 0.008 |
| read_prepare_buffer | 33,937 | 0.000 |
| read_prepare_target | 33,936 | 0.001 |
| wait_aio_and_post | 33,933 | 0.152 |

### 05-mixed-70r30w-4k

| stage | ops/s | mean ms |
|---|---:|---:|
| req_write | 2,290 | 10.335 |
| reliable_update | 7,022 | 6.595 |
| do_update | 7,022 | 2.122 |
| engine_update | 7,022 | 2.068 |
| reliable_forward | 7,022 | 3.741 |
| do_commit | 7,022 | 0.691 |
| engine_commit | 7,021 | 0.639 |
| req_read | 5,336 | 0.236 |
| aio_enqueue | 5,336 | 0.005 |
| wait_aio | 5,336 | 0.227 |
| do_query | 807 | 0.024 |
| do_remove | 50 | 6.095 |
| io_collect | 5,336 | 0.004 |
| io_getevents | 5,336 | 0.174 |
| io_submit | 5,336 | 0.013 |
| read_prepare_buffer | 5,336 | 0.000 |
| read_prepare_target | 5,336 | 0.001 |
| remove_range | 807 | 0.407 |
| req_remove_chunks | 50 | 6.519 |
| req_update | 4,681 | 4.781 |
| update_remote | 4,681 | 5.609 |
| wait_aio_and_post | 5,336 | 0.228 |
| wait_channel_lock | 7,021 | 0.003 |
| wait_chunk_lock | 7,021 | 0.003 |

### 06-rand-write-4k-qd1

| stage | ops/s | mean ms |
|---|---:|---:|
| req_write | 67 | 12.763 |
| reliable_update | 1,138 | 5.320 |
| do_update | 1,138 | 1.176 |
| engine_update | 1,137 | 1.069 |
| reliable_forward | 1,138 | 3.245 |
| do_commit | 1,138 | 0.834 |
| engine_commit | 1,137 | 0.739 |
| do_query | 4,997 | 0.046 |
| do_remove | 312 | 7.447 |
| remove_range | 4,993 | 0.515 |
| req_remove_chunks | 312 | 8.246 |
| req_update | 758 | 3.824 |
| update_remote | 758 | 4.862 |
| wait_channel_lock | 1,137 | 0.014 |
| wait_chunk_lock | 1,137 | 0.009 |

### 07-rand-read-4k-qd1

| stage | ops/s | mean ms |
|---|---:|---:|
| reliable_update | 824 | 4.694 |
| do_update | 824 | 0.921 |
| engine_update | 824 | 0.817 |
| reliable_forward | 824 | 2.876 |
| do_commit | 824 | 0.833 |
| engine_commit | 824 | 0.746 |
| req_read | 630 | 0.366 |
| aio_enqueue | 630 | 0.009 |
| wait_aio | 630 | 0.352 |
| do_query | 4,398 | 0.027 |
| do_remove | 275 | 7.491 |
| io_collect | 630 | 0.009 |
| io_getevents | 630 | 0.217 |
| io_submit | 630 | 0.030 |
| read_prepare_buffer | 630 | 0.001 |
| read_prepare_target | 630 | 0.002 |
| remove_range | 4,400 | 0.498 |
| req_remove_chunks | 275 | 7.969 |
| req_update | 549 | 3.339 |
| update_remote | 550 | 4.308 |
| wait_aio_and_post | 630 | 0.353 |
| wait_channel_lock | 824 | 0.015 |
| wait_chunk_lock | 824 | 0.009 |

### 08-smallfile-create

| stage | ops/s | mean ms |
|---|---:|---:|
| req_write | 305 | 7.631 |
| reliable_update | 916 | 4.772 |
| do_update | 916 | 1.006 |
| engine_update | 916 | 0.896 |
| reliable_forward | 916 | 2.909 |
| do_commit | 916 | 0.812 |
| engine_commit | 916 | 0.700 |
| do_query | 4,887 | 0.010 |
| req_update | 611 | 3.361 |
| update_remote | 611 | 4.361 |
| wait_channel_lock | 916 | 0.006 |
| wait_chunk_lock | 916 | 0.006 |
