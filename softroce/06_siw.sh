#!/usr/bin/env bash
# Soft-iWARP (siw): the other software RDMA device in Linux. It carries RDMA over a kernel TCP
# connection instead of UDP, so it gets TCP's segmentation offload. This measures it next to
# Soft-RoCE on the same link.
#   both hosts:  ./06_siw.sh setup
#   host A:      ./06_siw.sh server            (leave running)
#   host B:      ./06_siw.sh client <A's ip>
#   both hosts:  ./06_siw.sh teardown
# iWARP connections must be set up through the RDMA connection manager, hence -R below.
# 3FS sets up its queue pairs by hand (ibv_modify_qp with GIDs), which iWARP does not support, so
# 3FS cannot run on siw without rewriting its connection code. This script only measures the link.
set -uo pipefail
cd "$(dirname "$0")"; . ./common.sh
SIW=${SIW:-siw0}; DUR=${DUR:-10}; MODE=${1:-}; PEER=${2:-}
OUT=${OUT:-results/$(date +%Y%m%d-%H%M%S)-siw}
COMMON="-d $SIW -R -F"
TESTS=(
	"write_bw_64K|ib_write_bw|-s 65536 -D $DUR --report_gbits"
	"read_bw_64K|ib_read_bw|-s 65536 -D $DUR --report_gbits"
	"write_bw_1M|ib_write_bw|-s 1048576 -D $DUR --report_gbits"
	"write_bw_64K_8qp|ib_write_bw|-s 65536 -q 8 -D $DUR --report_gbits"
	"write_lat_4K|ib_write_lat|-s 4096 -D $DUR"
	"read_lat_4K|ib_read_lat|-s 4096 -D $DUR"
)
case "$MODE" in
	setup)
		sudo modprobe siw
		rdma link show | grep -q " $SIW/" || sudo rdma link add "$SIW" type siw netdev "$NETDEV"
		rdma link show | grep "$SIW" ;;
	teardown)
		sudo rdma link delete "$SIW" 2>/dev/null; sudo modprobe -r siw 2>/dev/null; rdma link show ;;
	server)
		echo "serving ${#TESTS[@]} siw tests on $IP (run the client now; Ctrl-C when done)"
		while true; do for t in "${TESTS[@]}"; do IFS='|' read -r n tool args <<<"$t"; $tool $COMMON $args >/dev/null 2>&1; done; done ;;
	client)
		[ -n "$PEER" ] || { echo "usage: $0 client <server-ip>"; exit 1; }
		mkdir -p "$OUT"
		for t in "${TESTS[@]}"; do
			IFS='|' read -r n tool args <<<"$t"; echo "running $n"; sleep 2
			$tool $COMMON $args "$PEER" > "$OUT/$n.txt" 2>&1
		done
		printf '\n%-18s %12s %12s\n' test value unit
		for t in "${TESTS[@]}"; do
			n=${t%%|*}; row=$(grep -E '^ *[0-9]+ +[0-9]+ ' "$OUT/$n.txt" 2>/dev/null | tail -1)
			[ -z "$row" ] && { printf '%-18s %12s\n' "$n" FAILED; continue; }
			if [[ $n == *lat* ]]; then echo "$row" | awk -v n="$n" '{printf "%-18s %12.2f %12s\n", n, $3, "usec avg"}'
			else echo "$row" | awk -v n="$n" '{printf "%-18s %12.2f %12s\n", n, $4, "Gbit/s"}'; fi
		done
		echo; echo "raw output: $OUT" ;;
	*) echo "usage: $0 setup | server | client <server-ip> | teardown"; exit 1 ;;
esac
