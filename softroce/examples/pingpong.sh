#!/usr/bin/env bash
# Raw-verbs ping-pong between two hosts.   server: ./pingpong.sh server    client: ./pingpong.sh client <server-ip>
cd "$(dirname "$0")/.."; . ./common.sh
case "${1:-}" in
	server) exec ibv_rc_pingpong -d "$RXE" -g "$(gid_index)" ;;
	client) exec ibv_rc_pingpong -d "$RXE" -g "$(gid_index)" "${2:?server ip}" ;;
	*) echo "usage: $0 server | client <server-ip>"; exit 1 ;;
esac
