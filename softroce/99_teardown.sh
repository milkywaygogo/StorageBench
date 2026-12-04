#!/usr/bin/env bash
# Remove the Soft-RoCE device and unload the module.
cd "$(dirname "$0")"; . ./common.sh
sudo rdma link delete "$RXE" 2>/dev/null && echo "deleted $RXE"
sudo modprobe -r rdma_rxe 2>/dev/null && echo "unloaded rdma_rxe"
true
