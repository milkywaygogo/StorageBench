# Running 3FS over TCP: what was tried and what was learned

3FS is built for RDMA. On this cluster the only RDMA available is Soft-RoCE, which is slow
(about 1 Gbit/s per connection). This note records the attempt to run 3FS on plain TCP instead:
the designs considered, the code on each branch, and the measurements.

All numbers: one client (the control node), 3 storage nodes, 3 replicas, single runs of the
9-test fio suite, about 10% run-to-run spread. Reproduce any column with
`bench/run_3fs_profile.sh <profile> [branch]`.

## Result in one table

Sequential tests in MiB/s, the others in IOPS. 64 fio jobs unless noted.

| Test | Soft-RoCE (tuned) | TCP, unpatched | TCP inline | TCP remote-transfer | TCP inline, wide client |
|---|---:|---:|---:|---:|---:|
| Results folder | `3fs-tuned` | `3fs-tcp` | `3fs-tcp-inline` | `3fs-tcp-rma` | `3fs-tcp-inline-wide` |
| 3FS branch | `main` | `main` | `dev/tcp-inline` | `dev/tcp-rma` | `dev/tcp-inline` |
| Sequential write 1M | 212 | 169 | 463 | 436 | **998** |
| Sequential read 1M | 1,070 | 1,889 | 3,273 | 2,454 | 3,236 |
| Random write 4k | 477 | 612 | 648 | 516 | **2,720** |
| Random read 4k | 10,983 | 16,726 | 19,117 | 10,414 | **31,829** |
| Mixed 70/30, read part | 1,208 | 1,471 | 1,527 | 1,227 | 5,330 |
| Mixed 70/30, write part | 530 | 642 | 665 | 537 | 2,291 |
| Random write 4k, 1 job, depth 1 | 50 (20.1 ms) | 58 (17.3 ms) | 66 (15.2 ms) | 55 (18.2 ms) | 66 (15.2 ms) |
| Random read 4k, 1 job, depth 1 | 396 (2.5 ms) | 603 (1.7 ms) | 720 (1.4 ms) | 420 (2.4 ms) | 658 (1.5 ms) |
| Small-file create | 334 | 345 | 362 | 346 | 359 |
| Small-file read | 10,793 | 16,427 | 18,993 | 10,073 | 22,472 |

No run had fio errors. The 8-job runs are in the same folders without the `-jobs64` suffix.

Best TCP variant against tuned Soft-RoCE: sequential write 4.7x, sequential read 3.0x, random
write 5.7x, random read 2.9x. Single-request write latency barely moves (20 ms to 15 ms), because
it is not a network cost (see "Where write time goes").

## Finding 1: 3FS can already run on TCP, by configuration alone

No code is needed to get a working TCP cluster. Upstream 3FS has two switches, both off:

- `force_use_tcp = true` (every `[...client]` section). RPC clients connect with TCP. An RDMA
  listener also accepts TCP on the same port, because RDMA connections are set up over TCP, and
  all services are registered for both transports.
- `max_inline_read_bytes`, `max_inline_write_bytes`, `max_inline_forward_bytes`. File data
  travels inside the RPC message, instead of being pulled or pushed by the storage server with
  one-sided RDMA. The limits must exceed the largest request (one 1 MiB chunk; one 4 MiB read
  batch), or the request falls back to RDMA and fails.

Profile: `ansible/playbooks/vars/3fs-tcp.yml`. It also kept 3FS's default timeouts and one
connection per peer, which Soft-RoCE could not survive; TCP needed neither workaround.

Reads improved at once (1,889 vs 1,070 MiB/s). Writes got slower (169 vs 212 MiB/s), which led to
the two bugs below.

## Finding 2: two defects in 3FS's TCP path (branch `dev/tcp-inline`)

| Commit | Problem | Fix |
|---|---|---|
| `net/tcp: set TCP_NODELAY on RPC sockets` | 3FS never disables Nagle's algorithm. A message that does not end on a segment boundary waits for the peer's delayed ACK. | `setsockopt(TCP_NODELAY)` in `TcpSocket::init()`, which both accepted and connecting sockets pass through. |
| `serde: write and read byte vectors as one block` | Inline data is a `std::vector<uint8_t>`. The serializer handled it one byte per call in both directions. A block fast path existed but was unreachable: the generic container branch came first, and the fast path tested `is_arithmetic` on the vector type instead of its element type. | A byte-vector branch that copies the block. The wire format is unchanged; `TestSerde.ByteVectorBlock` checks it against the element-wise encoding. |

The two were measured together: sequential write went from 169 to 463 MiB/s and sequential read
from 1,889 to 3,273 MiB/s. The serializer is the larger part for writes (my estimate from the
client doing about 6 ms of work per 1 MiB write before the fix; the two were not measured
separately).

## Finding 3: the client's defaults assume RDMA

After the fixes, throughput was still identical with 8 and 64 fio jobs. The storage-side stage
data showed only about 8 writes in flight at any time. With RDMA the client's CPU never touches
file data, so 3FS gives it very few workers. Over TCP the client serializes, checksums and copies
every byte.

Profile `3fs-tcp-inline-wide.yml` (same binary as `tcp-inline`):

| Setting | Default | Wide |
|---|---:|---:|
| `[io_worker_coros]` hi / lo (coroutines carrying FUSE I/O) | 8 | 64 |
| `num_io_threads`, `num_proc_threads` per RPC client | 2 | 16 |
| `max_concurrent_requests` (per traffic class) | 32 | 128 |
| `max_concurrent_requests_per_server` | 8 | 64 |

`max_concurrent_requests = 256` does not work: the metadata service refuses to start, because
256 x 384 update channels exceeds 3FS's limit of 65,535.

This gave the last column of the table. I changed all four settings at once, so which of them
matters most is not known. Sequential read did not improve (about 3.2 GB/s in every inline run);
its limit is somewhere else and was not investigated.

The same widening was never tried on Soft-RoCE, so part of the gap between the first and last
columns may be the client limits rather than the transport.

## Where write time goes

`ansible/playbooks/3fs-stages.yml` averages the storage service's own latency metrics over each
fio test and writes `storage-stages.md` into the run folder. For a single 4 KiB write at depth 1
(`3fs-tcp-inline`, test 06), per replica:

| Stage | Mean |
|---|---:|
| `engine_update` (chunk engine writes the data) | 2.4 ms |
| `engine_commit` (chunk engine commits the version) | 0.8 ms |
| Whole request on the head of the chain (`req_write`) | 13.7 ms |

The three replicas of a chain run one after another, so the engine alone accounts for about
3 x 3.2 = 9.6 ms of the 13.7 ms. The disks are not the reason: a 4 KiB synchronous write on the
same disk takes about 0.1 ms. So single-write latency is set by the storage engine and chain
replication, and no transport change will move it much. Why `engine_update` needs 2.4 ms for
4 KiB was not investigated; copy-on-write of the whole 1 MiB chunk is my guess.

## Design alternatives for the data path

| Approach | Branch | Status | Verdict |
|---|---|---|---|
| Data inline in the RPC message | `dev/tcp-inline` | Built, benchmarked | Best. Uses a path 3FS already has; one round trip per request. |
| Emulated one-sided read/write | `dev/tcp-rma` | Built, benchmarked | Works, slower. Keeps RDMA's flow (server pulls or pushes) at the cost of an extra round trip and an extra copy. |
| libfabric as the transport | none | Not built | Its `tcp` provider offers remote read/write over TCP, so it could replace both `IBSocket` and `TcpSocket`. That means rewriting 3FS's whole socket layer (about 3,000 lines) for a result the inline path already gives. |
| Soft-iWARP (`siw`) instead of Soft-RoCE | none | Link measured only | Not usable and not faster. See below. |

### `dev/tcp-rma`: emulated remote read/write

Commit `net: emulate one-sided RDMA read/write over TCP transports`, on top of `dev/tcp-inline`.

- `RemoteTransfer` (`src/common/net/RemoteTransfer.{h,cc}`) wraps a batch of transfers. On an
  RDMA transport it is the existing `IBSocket::RDMAReqBatch`. On a TCP transport it sends
  `RDMAControl::remoteRead` or `remoteWrite` back to the peer on the same connection, and the peer
  copies the bytes at the address in the buffer descriptor.
- `RDMABufRegistry` records every registered buffer. The peer serves only ranges inside a live
  buffer, and a buffer cannot be freed while a copy on it runs. Without this, a TCP peer could
  read or write arbitrary memory.
- The storage service takes the transport instead of the `IBSocket` and has one extra pair of
  transfer semaphores for TCP.

It needs only `force_use_tcp` (profile `3fs-tcp-rma.yml`); the inline limits stay 0. Compared with
inline on the same client settings it is slower on every test: sequential read 2,454 vs 3,273
MiB/s, random read 10,414 vs 19,117 IOPS, single read 2.4 vs 1.4 ms. Each request costs a second
round trip, and data read back is copied once more on arrival. Its one advantage is that request
size is not bounded by an inline limit.

### Soft-iWARP

`softroce/06_siw.sh` measures the kernel's other software RDMA device, which runs over TCP.
Control node to storage-1, 8 s per test:

| Test | Soft-iWARP | Soft-RoCE (earlier) |
|---|---:|---:|
| RDMA write, 64 KB, 1 connection | 0.79 Gbit/s | 0.9-1.0 Gbit/s |
| RDMA read, 64 KB, 1 connection | 1.57 Gbit/s | 1.8 Gbit/s |
| RDMA write, 64 KB, 8 connections | 7.96 Gbit/s | 8.5-9.0 Gbit/s |
| RDMA write latency, 4 KB | 479 us | 390 us |

So it is no faster. It also cannot carry 3FS as is: iWARP connections must be created through
the RDMA connection manager, and 3FS sets up its queue pairs by hand with `ibv_modify_qp` and GIDs
(`src/common/net/ib/IBConnect.cc`).

## Not done, and caveats

- **A deployment with no RDMA device at all was not tested.** `rxe0` was still present in every
  TCP run; it was only unused for RPC. 3FS has an `allow_no_usable_devices` switch that should
  cover this.
- **The dev branches are local only.** They are committed in the 3FS submodule but not pushed to
  the fork, and the parent repository still points the submodule at `e23f2af`.
- **Only the serde unit tests were run** on the patched branches (32 tests, all pass), plus the
  fio suite. 3FS's full test suite was not run.
- **Failure handling over TCP was not exercised** (node loss, chain resync). Resync uses the
  forwarding path, which the inline limit covers, but it was not tried.
- Message checksums and an extra copy per hop are inherent in the inline path; no zero-copy work
  was attempted.
- The cluster is left deployed with the last profile run, `tcp-rma`.
