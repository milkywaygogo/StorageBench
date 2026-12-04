#!/usr/bin/env bash
# Install the RDMA userspace tools (Ubuntu). Safe to re-run.
set -euo pipefail
sudo apt-get update -qq
sudo DEBIAN_FRONTEND=noninteractive apt-get install -y -qq \
	rdma-core ibverbs-utils rdmacm-utils perftest libibverbs-dev librdmacm-dev iperf3 iproute2
# rdma_rxe ships in linux-modules-extra-* on some kernels; check that it is loadable.
modinfo rdma_rxe >/dev/null || { echo "rdma_rxe module missing: install linux-modules-extra-$(uname -r)"; exit 1; }
echo "OK: tools installed, rdma_rxe module available"
