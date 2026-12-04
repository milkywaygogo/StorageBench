#!/usr/bin/env bash
# Create a Soft-RoCE (rxe) device on top of an Ethernet interface. Safe to re-run.
set -euo pipefail
cd "$(dirname "$0")"; . ./common.sh
[ -n "$IP" ] || { echo "no IPv4 address on $NETDEV"; exit 1; }
sudo modprobe rdma_rxe
if rdma link show "$RXE/1" >/dev/null 2>&1; then
	echo "$RXE already exists"
else
	sudo rdma link add "$RXE" type rxe netdev "$NETDEV"
fi
rdma link show "$RXE/1"
echo "netdev=$NETDEV ip=$IP gid_index=$(gid_index)"
echo "Reminder: peers must allow UDP port 4791 (RoCEv2) between each other."
