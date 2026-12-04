#!/usr/bin/env bash
# Jumbo frames for Soft-RoCE without changing the MTU of ordinary IP traffic.
#   ./05_jumbo.sh on        raise NETDEV to MTU (default 3900); auto-rollback after ROLLBACK seconds (default 300)
#   ./05_jumbo.sh confirm   keep the new MTU (cancel the rollback timer)
#   ./05_jumbo.sh off       back to 1500
#   ./05_jumbo.sh status
# How it stays safe: every gateway route on NETDEV is pinned to "mtu lock 1500", so traffic
# leaving the subnet keeps 1500-byte packets. The on-link subnet route is left alone: RoCE
# packets to peers follow it, and pinning it makes cross-node RDMA fail.
# Azure carries at most 3900-byte frames inside a VNet (4100 is dropped), so 3900 is the
# default; that gives RDMA MTU 2048. MTU=9000 is only useful for single-host loopback tests.
# EXPERIMENTAL between nodes: at MTU 3900, multi-packet RDMA writes failed in testing.
# Not persistent: a reboot (or a network restart) returns to 1500.
set -uo pipefail
cd "$(dirname "$0")"; . ./common.sh
MTU=${MTU:-3900}; ROLLBACK=${ROLLBACK:-300}; UNIT=softroce-mtu-rollback
routes() { ip route show dev "$NETDEV" | grep ' via \| mtu lock ' | sed -E 's/ mtu lock [0-9]+//; s/ +$//'; }
lock()   { routes | while read -r r; do sudo ip route change $r dev "$NETDEV" mtu lock 1500; done; }
unlock() { routes | while read -r r; do sudo ip route change $r dev "$NETDEV"; done; }
status() {
	echo "$NETDEV mtu $(cat /sys/class/net/$NETDEV/mtu), $RXE RDMA mtu $(ibv_devinfo -d "$RXE" 2>/dev/null | awk '/active_mtu/{print $2}')"
	echo "routes pinned to 1500: $(ip route show dev "$NETDEV" | grep -c 'mtu lock 1500')/$(ip route show dev "$NETDEV" | wc -l)"
	systemctl is-active --quiet $UNIT.timer && echo "rollback timer: ARMED (run '$0 confirm' to keep)" || echo "rollback timer: not armed"
}
case "${1:-status}" in
	on)
		sudo systemctl stop $UNIT.timer 2>/dev/null; sudo systemctl reset-failed $UNIT.service 2>/dev/null
		sudo systemd-run --quiet --unit=$UNIT --on-active="$ROLLBACK" /sbin/ip link set "$NETDEV" mtu 1500
		lock && sudo ip link set "$NETDEV" mtu "$MTU"; sleep 2; status ;;
	confirm) sudo systemctl stop $UNIT.timer && echo "rollback cancelled"; status ;;
	off) sudo systemctl stop $UNIT.timer 2>/dev/null; sudo ip link set "$NETDEV" mtu 1500; unlock; sleep 2; status ;;
	status) status ;;
	*) echo "usage: $0 on | confirm | off | status"; exit 1 ;;
esac
