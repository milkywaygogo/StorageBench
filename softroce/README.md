# Soft-RoCE environment for 3FS testing

Soft-RoCE (`rdma_rxe`) is a kernel module that emulates an RDMA NIC on top of a
normal Ethernet interface. RDMA programs such as 3FS run unchanged; the packets
travel as RoCEv2 inside UDP port 4791.

Tested on Ubuntu 26.04, kernel `7.0.0-1020-azure`, on `eth0` (172.21.0.4).

## Quick start (every node)

```bash
./01_install.sh     # RDMA tools: rdma-core, ibverbs-utils, rdmacm-utils, perftest
./02_setup_rxe.sh   # load rdma_rxe, create device rxe0 on eth0
./03_verify.sh      # device check + two loopback tests, prints PASS
```

Use another interface or device name with env vars: `NETDEV=eth1 RXE=rxe1 ./02_setup_rxe.sh`.

Remove everything with `./99_teardown.sh`.

### Things to know

- **Not persistent.** The rxe device disappears on reboot. Re-run `02_setup_rxe.sh`,
  or call it from a systemd oneshot unit ordered after `network-online.target`.
- **Firewall.** All nodes must allow **UDP 4791** to each other (Azure NSG: allowed
  by default inside one VNet; check any custom rules).
- **MTU.** With a 1500-byte Ethernet MTU the RDMA path MTU is 1024. That is normal.
- **GID index.** RoCEv2 over IPv4 uses the GID that embeds the IPv4 address
  (index 1 here). The scripts look it up; raw verbs tools need `-g 1` / `-x 1`.

## Examples

| What | Command | Shows |
|---|---|---|
| List devices, ports and GIDs with the verbs API | `make -C examples && ./examples/hello_verbs` | The smallest possible libibverbs program |
| Raw-verbs ping-pong between two hosts | `examples/pingpong.sh server`, then `examples/pingpong.sh client <ip>` | Queue pairs set up by hand |
| Connection-manager ping | `examples/rdmacm.sh server`, then `examples/rdmacm.sh client <ip>` | Connecting by IP address, the way 3FS does |

Other useful commands: `rdma link`, `rdma res show qp`, `ibv_devinfo -d rxe0`,
`rdma stat show link rxe0/1` (packet and error counters).

## Benchmark

```bash
./04_bench.sh loopback              # one host
./04_bench.sh server                # two hosts: on A, leave running
./04_bench.sh client <A's ip>       # on B
```

`DUR=30` changes seconds per test. Raw tool output lands in `results/<timestamp>-<mode>/`.

Loopback baseline on this machine (10 s per test, single run):

| Test | Result |
|---|---|
| send, 64 KB messages | 5.3 Gbit/s |
| RDMA write, 64 KB | 5.3 Gbit/s |
| RDMA read, 64 KB | 6.2 Gbit/s |
| RDMA write, 1 MB | 5.6 Gbit/s |
| RDMA write, 4 KB, 8 queue pairs | 15.1 Gbit/s (462k msgs/s) |
| send latency, 64 B | 16 µs avg |
| RDMA write latency, 4 KB | 19 µs avg |
| RDMA read latency, 4 KB | 9 µs avg |
| TCP (iperf3), same path | 45.5 Gbit/s |

Loopback never touches the wire, so these are an upper bound on CPU cost, not a
network measurement. One Soft-RoCE connection is about 8x slower than TCP here;
it scales with more queue pairs because each one uses another core.

## Jumbo frames (`05_jumbo.sh`)

Soft-RoCE takes its packet size from the interface MTU: 1500 gives RDMA MTU 1024,
9000 gives 4096. Fewer, larger packets cut the per-packet CPU cost.

```bash
./05_jumbo.sh on        # eth0 -> 9000, arms a 5-minute automatic rollback
./05_jumbo.sh confirm   # keep it (cancels the rollback)
./05_jumbo.sh off       # back to 1500
```

The script pins every route on the interface to `mtu lock 1500` first, so SSH and
other IP traffic keep using 1500-byte packets; only RDMA uses the larger frames.
The setting is lost on reboot or network restart.

Loopback, 8 s per test, single run:

| Test | MTU 1500 | MTU 9000 | Gain |
|---|---|---|---|
| RDMA write, 64 KB, 1 connection | 5.2 Gbit/s | 14.4 Gbit/s | 2.7x |
| RDMA write, 1 MB, 1 connection | 5.4 Gbit/s | 14.4 Gbit/s | 2.7x |
| RDMA write, 64 KB, 8 connections | 14.4 Gbit/s | 46.0 Gbit/s | 3.2x |
| RDMA write, 4 KB, 8 connections | 14.2 Gbit/s | 53.0 Gbit/s | 3.7x |
| RDMA write latency, 4 KB | 19.5 us | 16.3 us | |

### Between VMs (tested, control node to storage-1)

- **Azure carries frames up to 3900 bytes** inside the VNet; 4100 and above are dropped.
  So the largest useful setting is `MTU=3900` (the script default), giving RDMA MTU 2048.
  `MTU=9000` only helps single-host loopback.
- **The on-link subnet route must not be pinned to 1500.** With it pinned, every
  cross-node RDMA test failed. The script now pins only gateway routes.
- **Not reliable yet at 3900.** RDMA read and send worked (about 2.2-2.5 Gbit/s on one
  connection), but multi-packet RDMA writes failed with remote access errors, even
  though ping showed 0% loss at every size up to 3900. Cause not found.
  **Use MTU 1500 between nodes for now.**

## Two-node results at MTU 1500

Control node to storage-1, 8-10 s per test, single run:

| Test | Result |
|---|---|
| RDMA write, 64 KB, 1 connection | 0.9-1.0 Gbit/s |
| RDMA read, 64 KB, 1 connection | 1.8 Gbit/s |
| RDMA write, 4 KB or 64 KB, 8 connections | 8.5-9.0 Gbit/s |
| RDMA write latency, 4 KB | 390 us |
| TCP (iperf3), 1 stream | 10.1 Gbit/s |

Connection-manager pings pass between all 12 ordered pairs of the four nodes.
Throughput scales with connection count, so for 3FS raise `max_connections`.

## Soft-iWARP (`06_siw.sh`)

Linux has a second software RDMA device, `siw`, which carries RDMA over kernel TCP. Measured on
the same link (control node to storage-1) it is no faster than Soft-RoCE: 0.8 Gbit/s on one
connection, 8.0 Gbit/s on eight, 479 us write latency. 3FS cannot use it without a rewrite of
its connection setup, because iWARP needs the RDMA connection manager. Details in
`../docs/3fs-tcp.md`.

## The existing `mlx5_0` device cannot be used

This VM also shows a hardware RDMA device, `mlx5_0` (ConnectX-5 virtual function
from Azure Accelerated Networking). It does **not** support RoCE:

- `devlink dev param show` reports `enable_roce = false`
- its GID table is empty (`gid_tbl_len: 0`)
- `ibv_rc_pingpong` and `ib_write_bw` on it fail with "Couldn't create QP"

It only exists so DPDK-style programs can send raw Ethernet frames. For 3FS, pin
the config to Soft-RoCE with `device_filter = ["rxe0"]` in the `ib_devices` section.

## Notes for the 3FS deployment

- 3FS at this checkout no longer needs the Mellanox `ibdev2netdev` tool; it reads
  `/sys/class/infiniband` itself (`src/common/net/ib/IBDevice.cc`).
- That code looks for `ports/<n>/net` or a PCI `device` link. An rxe device has
  neither (its netdev is in `parent` and `ports/1/gid_attrs/ndevs/0`), so 3FS will
  log "netdev is unknown, maybe running in container" and treat the port as having
  no IP addresses. Not yet tested whether 3FS works in that state; if not, a small
  fallback in `ibdev2netdev()` that reads `gid_attrs/ndevs/0` should fix it.
