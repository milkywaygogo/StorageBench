// Minimal libibverbs example: list every RDMA device, its port state and its GID table.
// Build: make   Run: ./hello_verbs
#include <infiniband/verbs.h>
#include <stdio.h>

int main(void) {
	int n = 0;
	struct ibv_device **list = ibv_get_device_list(&n);
	if (!list) { perror("ibv_get_device_list"); return 1; }
	for (int i = 0; i < n; i++) {
		struct ibv_context *ctx = ibv_open_device(list[i]);
		if (!ctx) continue;
		struct ibv_device_attr dev;
		ibv_query_device(ctx, &dev);
		printf("%s: %d port(s), max_qp=%d, max_mr_size=%llu\n", ibv_get_device_name(list[i]),
		       dev.phys_port_cnt, dev.max_qp, (unsigned long long)dev.max_mr_size);
		for (int p = 1; p <= dev.phys_port_cnt; p++) {
			struct ibv_port_attr port;
			if (ibv_query_port(ctx, p, &port)) continue;
			printf("  port %d: state=%s link_layer=%s active_mtu=%d\n", p, ibv_port_state_str(port.state),
			       port.link_layer == IBV_LINK_LAYER_ETHERNET ? "Ethernet(RoCE)" : "InfiniBand",
			       128 << port.active_mtu);
			for (int g = 0; g < port.gid_tbl_len && g < 8; g++) {
				struct ibv_gid_entry e;
				if (ibv_query_gid_ex(ctx, p, g, &e, 0)) continue;
				const unsigned char *r = e.gid.raw;
				printf("    gid[%d] %s ", g, e.gid_type == IBV_GID_TYPE_ROCE_V2 ? "RoCEv2" : "other ");
				for (int b = 0; b < 16; b += 2) printf("%02x%02x%s", r[b], r[b + 1], b < 14 ? ":" : "\n");
			}
		}
		ibv_close_device(ctx);
	}
	ibv_free_device_list(list);
	return 0;
}
