#!/usr/bin/env bash
# One-line status per node: load, CPU, memory, root disk, network rate on eth0, RDMA device.
#   ./cluster-status.sh            all nodes
#   ./cluster-status.sh storage    one group
cd "$(dirname "$0")"
ansible "${1:-all}" -m shell -a '
c1=$(awk "/^cpu /{print \$2+\$3+\$4+\$7+\$8, \$5+\$6}" /proc/stat); n1=$(awk "/eth0:/{print \$2, \$10}" /proc/net/dev); sleep 1
c2=$(awk "/^cpu /{print \$2+\$3+\$4+\$7+\$8, \$5+\$6}" /proc/stat); n2=$(awk "/eth0:/{print \$2, \$10}" /proc/net/dev)
cpu=$(echo "$c1 $c2" | awk "{b=\$3-\$1; i=\$4-\$2; printf \"%.1f\", 100*b/(b+i)}")
net=$(echo "$n1 $n2" | awk "{printf \"rx %.1f tx %.1f Mbit/s\", (\$3-\$1)*8/1e6, (\$4-\$2)*8/1e6}")
mem=$(free -g | awk "/Mem:/{printf \"%d/%d GiB\", \$3, \$2}")
disk=$(df -h / | awk "NR==2{print \$3\"/\"\$2\" (\"\$5\")\"}")
rxe=$(rdma link 2>/dev/null | grep -c "rxe0/1 state ACTIVE")
echo "load $(awk "{print \$1}" /proc/loadavg) | cpu ${cpu}% of $(nproc) cores | mem $mem | disk / $disk | net $net | rxe0 $([ $rxe = 1 ] && echo up || echo DOWN)"
' 2>/dev/null | paste - - | sed -E 's/ \| CHANGED \| rc=0 >>\t/: /' | sort
