# Shared settings for the Soft-RoCE scripts. Override with env vars, e.g. NETDEV=eth1 ./02_setup_rxe.sh
NETDEV=${NETDEV:-eth0}          # Ethernet interface the software RDMA device rides on
RXE=${RXE:-rxe0}                # name of the Soft-RoCE device
IP=${IP:-$(ip -4 -o addr show "$NETDEV" 2>/dev/null | awk '{print $4}' | cut -d/ -f1 | head -1)}

# Index of the RoCEv2 GID that carries this host's IPv4 address (needed by verbs tools).
gid_index() {
	local want; want=$(printf '0000:0000:0000:0000:0000:ffff:%02x%02x:%02x%02x' $(echo "$IP" | tr . ' '))
	for f in /sys/class/infiniband/$RXE/ports/1/gids/*; do
		[ "$(cat "$f" 2>/dev/null)" = "$want" ] || continue
		local i=${f##*/}
		grep -q "RoCE v2" "/sys/class/infiniband/$RXE/ports/1/gid_attrs/types/$i" 2>/dev/null && { echo "$i"; return; }
	done
	echo 1
}
