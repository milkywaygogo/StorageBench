#!/usr/bin/env bash
# Connection-manager examples from rdma-core (address resolution by IP, like 3FS does).
#   server: ./rdmacm.sh server      client: ./rdmacm.sh client <server-ip>
cd "$(dirname "$0")/.."; . ./common.sh
case "${1:-}" in
	server) echo "rping server on $IP (Ctrl-C to stop)"; exec rping -s -a "$IP" -v -P ;;
	client) rping -c -a "${2:?server ip}" -C 5 -v && ucmatose -s "${2}" 2>/dev/null | tail -3 ;;
	*) echo "usage: $0 server | client <server-ip>"; exit 1 ;;
esac
