# Storage-service stage latency per fio test: 3fs-tcp-rma-jobs64

Mean milliseconds per operation inside the storage services (all nodes, weighted by count),
and operations per second summed over the nodes. A write passes through `req_write` on the
head of its chain only; `do_update`/`engine_*` run once per replica.

### 01-seq-write-1M

| stage | ops/s | mean ms |
|---|---:|---:|
| req_write | 437 | 16.504 |
| reliable_update | 1,310 | 10.570 |
| do_update | 1,310 | 4.058 |
| engine_update | 1,310 | 1.343 |
| reliable_forward | 1,310 | 5.776 |
| do_commit | 1,310 | 0.688 |
| engine_commit | 1,310 | 0.592 |
| do_query | 3 | 0.013 |
| req_update | 874 | 7.615 |
| update_remote | 873 | 8.562 |
| wait_channel_lock | 1,310 | 0.005 |
| wait_chunk_lock | 1,310 | 0.004 |
| write_wait_post | 1,310 | 2.612 |
| write_wait_sem | 1,310 | 0.000 |

### 02-seq-read-1M

| stage | ops/s | mean ms |
|---|---:|---:|
| reliable_update | 1,018 | 4.193 |
| do_update | 1,018 | 0.817 |
| engine_update | 1,018 | 0.730 |
| reliable_forward | 1,018 | 2.549 |
| do_commit | 1,018 | 0.762 |
| engine_commit | 1,018 | 0.689 |
| req_read | 2,488 | 4.016 |
| aio_enqueue | 2,488 | 0.009 |
| wait_aio | 2,488 | 0.757 |
| wait_post | 2,488 | 3.239 |
| do_query | 5,429 | 0.038 |
| do_remove | 340 | 6.691 |
| io_collect | 2,488 | 0.010 |
| io_getevents | 2,488 | 0.613 |
| io_submit | 2,489 | 0.061 |
| read_prepare_buffer | 2,488 | 0.001 |
| read_prepare_target | 2,488 | 0.003 |
| remove_range | 5,427 | 0.459 |
| req_remove_chunks | 339 | 7.350 |
| req_update | 678 | 2.981 |
| update_remote | 678 | 3.819 |
| wait_aio_and_post | 2,488 | 4.002 |
| wait_batch | 2,488 | 0.001 |
| wait_channel_lock | 1,018 | 0.013 |
| wait_chunk_lock | 1,018 | 0.007 |
| wait_sem | 2,488 | 0.000 |

### 03-rand-write-4k

| stage | ops/s | mean ms |
|---|---:|---:|
| req_write | 514 | 14.083 |
| reliable_update | 2,313 | 7.411 |
| do_update | 2,313 | 2.424 |
| engine_update | 2,313 | 1.713 |
| reliable_forward | 2,313 | 4.148 |
| do_commit | 2,313 | 0.788 |
| engine_commit | 2,313 | 0.701 |
| do_query | 4,118 | 0.072 |
| do_remove | 257 | 6.477 |
| remove_range | 4,121 | 0.480 |
| req_remove_chunks | 257 | 7.682 |
| req_update | 1,542 | 5.367 |
| update_remote | 1,542 | 6.217 |
| wait_channel_lock | 2,313 | 0.008 |
| wait_chunk_lock | 2,313 | 0.006 |
| write_wait_post | 1,542 | 0.913 |
| write_wait_sem | 1,542 | 0.000 |

### 04-rand-read-4k

| stage | ops/s | mean ms |
|---|---:|---:|
| reliable_update | 799 | 3.783 |
| do_update | 799 | 0.730 |
| engine_update | 799 | 0.648 |
| reliable_forward | 799 | 2.294 |
| do_commit | 799 | 0.700 |
| engine_commit | 799 | 0.630 |
| req_read | 10,446 | 0.930 |
| aio_enqueue | 10,446 | 0.006 |
| wait_aio | 10,446 | 0.185 |
| wait_post | 10,446 | 0.733 |
| do_query | 4,264 | 0.094 |
| do_remove | 266 | 6.145 |
| io_collect | 10,446 | 0.005 |
| io_getevents | 10,446 | 0.141 |
| io_submit | 10,446 | 0.012 |
| read_prepare_buffer | 10,446 | 0.000 |
| read_prepare_target | 10,446 | 0.001 |
| remove_range | 4,264 | 0.481 |
| req_remove_chunks | 266 | 7.704 |
| req_update | 532 | 2.638 |
| update_remote | 533 | 3.437 |
| wait_aio_and_post | 10,446 | 0.921 |
| wait_batch | 10,446 | 0.001 |
| wait_channel_lock | 799 | 0.012 |
| wait_chunk_lock | 799 | 0.007 |
| wait_sem | 10,446 | 0.000 |

### 05-mixed-70r30w-4k

| stage | ops/s | mean ms |
|---|---:|---:|
| req_write | 535 | 13.659 |
| reliable_update | 2,378 | 7.242 |
| do_update | 2,377 | 2.370 |
| engine_update | 2,377 | 1.674 |
| reliable_forward | 2,378 | 4.059 |
| do_commit | 2,378 | 0.762 |
| engine_commit | 2,378 | 0.680 |
| req_read | 1,225 | 1.079 |
| aio_enqueue | 1,225 | 0.008 |
| wait_aio | 1,225 | 0.282 |
| wait_post | 1,225 | 0.780 |
| do_query | 4,126 | 0.026 |
| do_remove | 258 | 6.257 |
| io_collect | 1,225 | 0.010 |
| io_getevents | 1,225 | 0.183 |
| io_submit | 1,225 | 0.023 |
| read_prepare_buffer | 1,225 | 0.001 |
| read_prepare_target | 1,225 | 0.002 |
| remove_range | 4,126 | 0.419 |
| req_remove_chunks | 258 | 6.714 |
| req_update | 1,585 | 5.257 |
| update_remote | 1,586 | 6.085 |
| wait_aio_and_post | 1,225 | 1.066 |
| wait_batch | 1,225 | 0.001 |
| wait_channel_lock | 2,378 | 0.008 |
| wait_chunk_lock | 2,378 | 0.006 |
| wait_sem | 1,225 | 0.000 |
| write_wait_post | 1,606 | 0.890 |
| write_wait_sem | 1,606 | 0.000 |

### 06-rand-write-4k-qd1

| stage | ops/s | mean ms |
|---|---:|---:|
| req_write | 54 | 16.207 |
| reliable_update | 1,445 | 4.877 |
| do_update | 1,445 | 1.116 |
| engine_update | 1,445 | 0.895 |
| reliable_forward | 1,445 | 2.911 |
| do_commit | 1,445 | 0.790 |
| engine_commit | 1,445 | 0.706 |
| do_query | 2,930 | 0.031 |
| do_remove | 427 | 6.729 |
| remove_range | 2,930 | 1.000 |
| req_remove_chunks | 183 | 13.325 |
| req_update | 964 | 3.454 |
| update_remote | 963 | 4.365 |
| wait_channel_lock | 1,446 | 0.010 |
| wait_chunk_lock | 1,446 | 0.007 |
| write_wait_post | 162 | 1.137 |
| write_wait_sem | 162 | 0.001 |

### 07-rand-read-4k-qd1

| stage | ops/s | mean ms |
|---|---:|---:|
| reliable_update | 2,290 | 3.853 |
| do_update | 2,290 | 0.700 |
| engine_update | 2,290 | 0.632 |
| reliable_forward | 2,290 | 2.380 |
| do_commit | 2,290 | 0.725 |
| engine_commit | 2,290 | 0.659 |
| req_read | 423 | 1.199 |
| aio_enqueue | 423 | 0.010 |
| wait_aio | 423 | 0.332 |
| wait_post | 423 | 0.847 |
| do_query | 24 | 0.225 |
| do_remove | 764 | 6.169 |
| io_collect | 423 | 0.007 |
| io_getevents | 423 | 0.207 |
| io_submit | 423 | 0.029 |
| read_prepare_buffer | 423 | 0.001 |
| read_prepare_target | 423 | 0.003 |
| remove_range | 24 | 197.643 |
| req_remove_chunks | 2 | 3163.048 |
| req_update | 1,526 | 2.716 |
| update_remote | 1,527 | 3.567 |
| wait_aio_and_post | 423 | 1.184 |
| wait_batch | 423 | 0.001 |
| wait_channel_lock | 2,289 | 0.006 |
| wait_chunk_lock | 2,289 | 0.005 |
| wait_sem | 423 | 0.000 |

### 08-smallfile-create

| stage | ops/s | mean ms |
|---|---:|---:|
| req_write | 301 | 10.110 |
| reliable_update | 903 | 6.420 |
| do_update | 903 | 1.952 |
| engine_update | 903 | 0.889 |
| reliable_forward | 903 | 3.645 |
| do_commit | 903 | 0.779 |
| engine_commit | 903 | 0.669 |
| do_query | 4,817 | 0.011 |
| req_update | 602 | 4.592 |
| update_remote | 602 | 5.465 |
| wait_channel_lock | 903 | 0.006 |
| wait_chunk_lock | 903 | 0.006 |
| write_wait_post | 903 | 0.942 |
| write_wait_sem | 903 | 0.000 |
