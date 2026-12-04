#!/usr/bin/env bash
# RDMA-over-Soft-RoCE benchmark with a TCP baseline.
#   one host:   ./04_bench.sh loopback
#   two hosts:  ./04_bench.sh server            (on host A, leave running)
#               ./04_bench.sh client <A's ip>   (on host B)
# Tunables: DUR=seconds per test (default 10), OUT=results dir.
set -uo pipefail
cd "$(dirname "$0")"; . ./common.sh
DUR=${DUR:-10}; G=$(gid_index); MODE=${1:-}; PEER=${2:-}
OUT=${OUT:-results/$(date +%Y%m%d-%H%M%S)-$MODE}
COMMON="-d $RXE -x $G -F"
# name | tool | args
TESTS=(
	"send_bw_64K|ib_send_bw|-s 65536 -D $DUR --report_gbits"
	"write_bw_64K|ib_write_bw|-s 65536 -D $DUR --report_gbits"
	"read_bw_64K|ib_read_bw|-s 65536 -D $DUR --report_gbits"
	"write_bw_1M|ib_write_bw|-s 1048576 -D $DUR --report_gbits"
	"write_bw_4K_8qp|ib_write_bw|-s 4096 -q 8 -D $DUR --report_gbits"
	"send_lat_64B|ib_send_lat|-s 64 -D $DUR"
	"write_lat_4K|ib_write_lat|-s 4096 -D $DUR"
	"read_lat_4K|ib_read_lat|-s 4096 -D $DUR"
)
server_one() { IFS='|' read -r n tool args <<<"$1"; $tool $COMMON $args >/dev/null 2>&1; }
client_one() { IFS='|' read -r n tool args <<<"$1"; $tool $COMMON $args "$2" > "$OUT/$n.txt" 2>&1; }
summarize() {
	printf '\n%-18s %12s %12s %12s\n' test value unit extra
	for t in "${TESTS[@]}"; do
		n=${t%%|*}; f="$OUT/$n.txt"; row=$(grep -E '^ *[0-9]+ +[0-9]+ ' "$f" 2>/dev/null | tail -1)
		[ -z "$row" ] && { printf '%-18s %12s\n' "$n" FAILED; continue; }
		if [[ $n == *lat* ]]; then   # duration mode prints: bytes iters t_avg[usec] tps
			echo "$row" | awk -v n="$n" '{printf "%-18s %12.2f %12s %12s\n", n, $3, "usec avg", int($4) " ops/s"}'
		else                         # bytes iters peak avg msgrate
			echo "$row" | awk -v n="$n" '{printf "%-18s %12.2f %12s %12s\n", n, $4, "Gbit/s", $5 " Mpps"}'
		fi
	done
	[ -f "$OUT/tcp.txt" ] && awk '/receiver/ {printf "%-18s %12.2f %12s %12s\n", "tcp_iperf3", $7, $8, "baseline"}' "$OUT/tcp.txt" | tail -1
	echo; echo "raw output: $OUT"
}
case "$MODE" in
	server)
		echo "serving ${#TESTS[@]} RDMA tests + iperf3 on $IP (run the client now; Ctrl-C when done)"
		while true; do for t in "${TESTS[@]}"; do server_one "$t"; done; iperf3 -s -1 -B "$IP" >/dev/null 2>&1; done ;;
	client)
		[ -n "$PEER" ] || { echo "usage: $0 client <server-ip>"; exit 1; }
		mkdir -p "$OUT"
		for t in "${TESTS[@]}"; do echo "running ${t%%|*}"; sleep 2; client_one "$t" "$PEER"; done
		sleep 2; iperf3 -c "$PEER" -t "$DUR" > "$OUT/tcp.txt" 2>&1
		summarize ;;
	loopback)
		mkdir -p "$OUT"
		for t in "${TESTS[@]}"; do echo "running ${t%%|*}"; server_one "$t" & sleep 1; client_one "$t" "$IP"; wait; done
		iperf3 -s -1 -B "$IP" >/dev/null 2>&1 & sleep 1; iperf3 -c "$IP" -t "$DUR" > "$OUT/tcp.txt" 2>&1; wait
		summarize ;;
	*) echo "usage: $0 loopback | server | client <server-ip>"; exit 1 ;;
esac
