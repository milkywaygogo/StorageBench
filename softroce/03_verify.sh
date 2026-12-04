#!/usr/bin/env bash
# Check the device and run two loopback tests on this host.
set -uo pipefail
cd "$(dirname "$0")"; . ./common.sh
G=$(gid_index); fail=0
echo "== device"; ibv_devinfo -d "$RXE" | grep -E "hca_id|transport|state|active_mtu|link_layer" || fail=1
echo "== GID $G: $(cat /sys/class/infiniband/$RXE/ports/1/gids/$G) ($(cat /sys/class/infiniband/$RXE/ports/1/gid_attrs/types/$G))"
echo "== ibv_rc_pingpong (raw verbs, loopback)"
ibv_rc_pingpong -d "$RXE" -g "$G" >/dev/null 2>&1 & S=$!; sleep 1
ibv_rc_pingpong -d "$RXE" -g "$G" "$IP" 2>&1 | tail -2 || fail=1; wait $S || fail=1
echo "== rping (connection manager, loopback)"
rping -s -a "$IP" -C 5 >/dev/null 2>&1 & S=$!; sleep 1
rping -c -a "$IP" -C 5 -v 2>&1 | tail -2 || fail=1; wait $S || fail=1
[ $fail = 0 ] && echo "PASS" || { echo "FAIL"; exit 1; }
