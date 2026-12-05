# Storage-service stage latency per fio test: 3fs-tcp-inline-jobs64

Mean milliseconds per operation inside the storage services (all nodes, weighted by count),
and operations per second summed over the nodes. A write passes through `req_write` on the
head of its chain only; `do_update`/`engine_*` run once per replica.

### 01-seq-write-1M

| stage | ops/s | mean ms |
|---|---:|---:|
| req_write | 465 | 13.464 |
| reliable_update | 1,399 | 8.037 |
| do_update | 1,399 | 1.619 |
| engine_update | 1,399 | 1.453 |
| reliable_forward | 1,399 | 5.405 |
| do_commit | 1,399 | 0.684 |
| engine_commit | 1,399 | 0.593 |
| do_query | 4 | 0.013 |
| req_update | 934 | 5.493 |
| update_remote | 930 | 8.033 |
| wait_channel_lock | 1,399 | 0.006 |
| wait_chunk_lock | 1,399 | 0.005 |

### 02-seq-read-1M

| stage | ops/s | mean ms |
|---|---:|---:|
| reliable_update | 370 | 4.077 |
| do_update | 370 | 0.766 |
| engine_update | 370 | 0.688 |
| reliable_forward | 370 | 2.558 |
| do_commit | 370 | 0.698 |
| engine_commit | 370 | 0.632 |
| req_read | 3,320 | 0.832 |
| aio_enqueue | 3,320 | 0.007 |
| wait_aio | 3,320 | 0.692 |
| do_query | 1,967 | 0.022 |
| do_remove | 123 | 6.520 |
| io_collect | 3,320 | 0.008 |
| io_getevents | 3,320 | 0.566 |
| io_submit | 3,320 | 0.054 |
| read_prepare_buffer | 3,320 | 0.001 |
| read_prepare_target | 3,320 | 0.002 |
| remove_range | 1,967 | 0.432 |
| req_remove_chunks | 123 | 6.913 |
| req_update | 247 | 2.887 |
| update_remote | 246 | 3.838 |
| wait_aio_and_post | 3,320 | 0.820 |
| wait_channel_lock | 370 | 0.008 |
| wait_chunk_lock | 370 | 0.005 |

### 03-rand-write-4k

| stage | ops/s | mean ms |
|---|---:|---:|
| req_write | 644 | 11.106 |
| reliable_update | 2,882 | 6.095 |
| do_update | 2,882 | 1.751 |
| engine_update | 2,882 | 1.668 |
| reliable_forward | 2,882 | 3.559 |
| do_commit | 2,882 | 0.737 |
| engine_commit | 2,882 | 0.664 |
| do_query | 5,065 | 0.021 |
| do_remove | 317 | 6.437 |
| remove_range | 5,065 | 0.426 |
| req_remove_chunks | 317 | 6.811 |
| req_update | 1,921 | 4.377 |
| update_remote | 1,921 | 5.336 |
| wait_channel_lock | 2,882 | 0.006 |
| wait_chunk_lock | 2,882 | 0.006 |

### 04-rand-read-4k

| stage | ops/s | mean ms |
|---|---:|---:|
| reliable_update | 870 | 3.781 |
| do_update | 870 | 0.698 |
| engine_update | 870 | 0.629 |
| reliable_forward | 870 | 2.368 |
| do_commit | 870 | 0.661 |
| engine_commit | 870 | 0.602 |
| req_read | 19,140 | 0.176 |
| aio_enqueue | 19,141 | 0.005 |
| wait_aio | 19,141 | 0.167 |
| do_query | 4,635 | 0.023 |
| do_remove | 290 | 6.100 |
| io_collect | 19,140 | 0.003 |
| io_getevents | 19,140 | 0.130 |
| io_submit | 19,140 | 0.010 |
| read_prepare_buffer | 19,141 | 0.000 |
| read_prepare_target | 19,140 | 0.001 |
| remove_range | 4,635 | 0.407 |
| req_remove_chunks | 290 | 6.515 |
| req_update | 580 | 2.650 |
| update_remote | 580 | 3.551 |
| wait_aio_and_post | 19,140 | 0.168 |
| wait_channel_lock | 871 | 0.007 |
| wait_chunk_lock | 871 | 0.005 |

### 05-mixed-70r30w-4k

| stage | ops/s | mean ms |
|---|---:|---:|
| req_write | 662 | 10.909 |
| reliable_update | 2,854 | 6.062 |
| do_update | 2,854 | 1.746 |
| engine_update | 2,854 | 1.662 |
| reliable_forward | 2,854 | 3.538 |
| do_commit | 2,854 | 0.727 |
| engine_commit | 2,854 | 0.651 |
| req_read | 1,514 | 0.288 |
| aio_enqueue | 1,514 | 0.008 |
| wait_aio | 1,514 | 0.275 |
| do_query | 4,625 | 0.039 |
| do_remove | 289 | 6.366 |
| io_collect | 1,514 | 0.010 |
| io_getevents | 1,514 | 0.181 |
| io_submit | 1,514 | 0.021 |
| read_prepare_buffer | 1,514 | 0.000 |
| read_prepare_target | 1,514 | 0.002 |
| remove_range | 4,625 | 0.440 |
| req_remove_chunks | 289 | 7.041 |
| req_update | 1,903 | 4.349 |
| update_remote | 1,902 | 5.305 |
| wait_aio_and_post | 1,514 | 0.276 |
| wait_channel_lock | 2,854 | 0.005 |
| wait_chunk_lock | 2,854 | 0.005 |

### 06-rand-write-4k-qd1

| stage | ops/s | mean ms |
|---|---:|---:|
| req_write | 66 | 13.072 |
| reliable_update | 1,028 | 5.491 |
| do_update | 1,028 | 1.235 |
| engine_update | 1,028 | 1.116 |
| reliable_forward | 1,028 | 3.330 |
| do_commit | 1,028 | 0.861 |
| engine_commit | 1,028 | 0.756 |
| do_query | 4,416 | 0.064 |
| do_remove | 276 | 7.682 |
| remove_range | 4,416 | 0.546 |
| req_remove_chunks | 276 | 8.744 |
| req_update | 685 | 3.905 |
| update_remote | 685 | 4.993 |
| wait_channel_lock | 1,028 | 0.009 |
| wait_chunk_lock | 1,028 | 0.007 |

### 07-rand-read-4k-qd1

| stage | ops/s | mean ms |
|---|---:|---:|
| reliable_update | 3,650 | 3.965 |
| do_update | 3,649 | 0.714 |
| engine_update | 3,649 | 0.649 |
| reliable_forward | 3,650 | 2.482 |
| do_commit | 3,650 | 0.725 |
| engine_commit | 3,650 | 0.660 |
| req_read | 730 | 0.294 |
| aio_enqueue | 730 | 0.008 |
| wait_aio | 730 | 0.280 |
| do_query | 38 | 0.185 |
| do_remove | 1,217 | 6.429 |
| io_collect | 730 | 0.007 |
| io_getevents | 730 | 0.186 |
| io_submit | 730 | 0.025 |
| read_prepare_buffer | 730 | 0.001 |
| read_prepare_target | 730 | 0.002 |
| remove_range | 38 | 205.995 |
| req_remove_chunks | 2 | 3299.742 |
| req_update | 2,433 | 2.752 |
| update_remote | 2,434 | 3.719 |
| wait_aio_and_post | 730 | 0.281 |
| wait_channel_lock | 3,649 | 0.004 |
| wait_chunk_lock | 3,649 | 0.005 |

### 08-smallfile-create

| stage | ops/s | mean ms |
|---|---:|---:|
| req_write | 304 | 7.616 |
| reliable_update | 911 | 4.757 |
| do_update | 911 | 1.012 |
| engine_update | 911 | 0.893 |
| reliable_forward | 911 | 2.929 |
| do_commit | 911 | 0.771 |
| engine_commit | 911 | 0.663 |
| do_query | 4,861 | 0.010 |
| req_update | 608 | 3.346 |
| update_remote | 608 | 4.391 |
| wait_channel_lock | 911 | 0.007 |
| wait_chunk_lock | 911 | 0.006 |
