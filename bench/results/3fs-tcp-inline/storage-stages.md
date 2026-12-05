# Storage-service stage latency per fio test: 3fs-tcp-inline

Mean milliseconds per operation inside the storage services (all nodes, weighted by count),
and operations per second summed over the nodes. A write passes through `req_write` on the
head of its chain only; `do_update`/`engine_*` run once per replica.

### 01-seq-write-1M

| stage | ops/s | mean ms |
|---|---:|---:|
| req_write | 450 | 13.433 |
| reliable_update | 1,349 | 8.121 |
| do_update | 1,349 | 1.532 |
| engine_update | 1,349 | 1.358 |
| reliable_forward | 1,349 | 5.537 |
| do_commit | 1,349 | 0.703 |
| engine_commit | 1,349 | 0.603 |
| req_update | 899 | 5.632 |
| update_remote | 899 | 8.221 |
| wait_channel_lock | 1,349 | 0.006 |
| wait_chunk_lock | 1,349 | 0.005 |

### 02-seq-read-1M

| stage | ops/s | mean ms |
|---|---:|---:|
| req_read | 3,242 | 0.859 |
| aio_enqueue | 3,242 | 0.007 |
| wait_aio | 3,242 | 0.725 |
| io_collect | 3,242 | 0.010 |
| io_getevents | 3,242 | 0.579 |
| io_submit | 3,243 | 0.057 |
| read_prepare_buffer | 3,242 | 0.001 |
| read_prepare_target | 3,242 | 0.002 |
| wait_aio_and_post | 3,242 | 0.847 |

### 03-rand-write-4k

| stage | ops/s | mean ms |
|---|---:|---:|
| req_write | 633 | 11.241 |
| reliable_update | 1,900 | 7.197 |
| do_update | 1,900 | 2.265 |
| engine_update | 1,900 | 2.171 |
| reliable_forward | 1,900 | 4.128 |
| do_commit | 1,900 | 0.759 |
| engine_commit | 1,900 | 0.670 |
| req_update | 1,266 | 5.191 |
| update_remote | 1,267 | 6.190 |
| wait_channel_lock | 1,900 | 0.005 |
| wait_chunk_lock | 1,900 | 0.005 |

### 04-rand-read-4k

| stage | ops/s | mean ms |
|---|---:|---:|
| req_read | 19,351 | 0.174 |
| aio_enqueue | 19,351 | 0.005 |
| wait_aio | 19,351 | 0.166 |
| io_collect | 19,351 | 0.003 |
| io_getevents | 19,351 | 0.130 |
| io_submit | 19,351 | 0.010 |
| read_prepare_buffer | 19,351 | 0.000 |
| read_prepare_target | 19,350 | 0.001 |
| wait_aio_and_post | 19,351 | 0.167 |

### 05-mixed-70r30w-4k

| stage | ops/s | mean ms |
|---|---:|---:|
| req_write | 655 | 10.949 |
| reliable_update | 1,964 | 6.993 |
| do_update | 1,964 | 2.201 |
| engine_update | 1,964 | 2.117 |
| reliable_forward | 1,964 | 4.002 |
| do_commit | 1,964 | 0.748 |
| engine_commit | 1,965 | 0.667 |
| req_read | 1,505 | 0.295 |
| aio_enqueue | 1,505 | 0.008 |
| wait_aio | 1,505 | 0.282 |
| io_collect | 1,505 | 0.007 |
| io_getevents | 1,505 | 0.187 |
| io_submit | 1,505 | 0.023 |
| read_prepare_buffer | 1,505 | 0.000 |
| read_prepare_target | 1,505 | 0.002 |
| req_update | 1,309 | 5.028 |
| update_remote | 1,310 | 5.999 |
| wait_aio_and_post | 1,505 | 0.283 |
| wait_channel_lock | 1,965 | 0.005 |
| wait_chunk_lock | 1,965 | 0.005 |

### 06-rand-write-4k-qd1

| stage | ops/s | mean ms |
|---|---:|---:|
| req_write | 63 | 13.710 |
| reliable_update | 188 | 8.615 |
| do_update | 188 | 2.529 |
| engine_update | 188 | 2.405 |
| reliable_forward | 188 | 5.130 |
| do_commit | 188 | 0.899 |
| engine_commit | 188 | 0.772 |
| req_update | 126 | 6.096 |
| update_remote | 125 | 7.692 |
| wait_channel_lock | 188 | 0.010 |
| wait_chunk_lock | 188 | 0.007 |

### 07-rand-read-4k-qd1

| stage | ops/s | mean ms |
|---|---:|---:|
| req_read | 635 | 0.434 |
| aio_enqueue | 635 | 0.009 |
| wait_aio | 635 | 0.419 |
| io_collect | 635 | 0.011 |
| io_getevents | 635 | 0.261 |
| io_submit | 635 | 0.035 |
| read_prepare_buffer | 635 | 0.001 |
| read_prepare_target | 635 | 0.002 |
| wait_aio_and_post | 635 | 0.420 |

### 08-smallfile-create

| stage | ops/s | mean ms |
|---|---:|---:|
| req_write | 306 | 7.409 |
| reliable_update | 919 | 4.576 |
| do_update | 919 | 0.991 |
| engine_update | 919 | 0.885 |
| reliable_forward | 919 | 2.803 |
| do_commit | 919 | 0.742 |
| engine_commit | 919 | 0.640 |
| do_query | 4,902 | 0.009 |
| req_update | 613 | 3.178 |
| update_remote | 613 | 4.201 |
| wait_channel_lock | 919 | 0.007 |
| wait_chunk_lock | 919 | 0.006 |

### 09-smallfile-read

| stage | ops/s | mean ms |
|---|---:|---:|
| req_read | 5,701 | 0.261 |
| aio_enqueue | 5,701 | 0.008 |
| wait_aio | 5,701 | 0.249 |
| io_collect | 5,701 | 0.008 |
| io_getevents | 5,702 | 0.170 |
| io_submit | 5,699 | 0.018 |
| read_prepare_buffer | 5,703 | 0.000 |
| read_prepare_target | 5,702 | 0.002 |
| wait_aio_and_post | 5,699 | 0.250 |
