#!/usr/bin/env bash
# Run the full CephFS matrix: default and tuned profile, each at 8 and 64 jobs.
# Takes about 45 minutes. Whatever file system is deployed must be torn down first.
#   bench/run_ceph_matrix.sh
# Full Ansible output goes to bench/logs/ (not tracked by Git).
set -euo pipefail
cd "$(dirname "$0")/../ansible"
LOGS=../bench/logs; mkdir -p "$LOGS"
MNT=/fsbench/cephfs/bench
step() { # name, ansible-playbook arguments...
	local name=$1; shift
	echo "$(date +%T) start  $name"
	if ! ansible-playbook "$@" > "$LOGS/$name.log" 2>&1; then
		echo "$(date +%T) FAILED $name (see bench/logs/$name.log)"; grep -E "^(fatal|failed)" "$LOGS/$name.log" | cut -c1-600 | head -3; exit 1
	fi
	echo "$(date +%T) done   $name"
}
bench() { # label, extra args...
	local label=$1; shift
	step "bench-$label" playbooks/bench-fio.yml -e bench_label="$label" -e bench_dir="$MNT" "$@"
}
J64="-e bench_jobs=64 -e bench_file_gb=1"

step ceph-deploy-default playbooks/ceph-deploy.yml
bench cephfs
bench cephfs-jobs64 $J64
step ceph-teardown playbooks/ceph-teardown.yml -e confirm=yes
step ceph-deploy-tuned playbooks/ceph-deploy.yml -e @playbooks/vars/ceph-tuned.yml
bench cephfs-tuned
bench cephfs-tuned-jobs64 $J64
echo "$(date +%T) matrix complete; tuned Ceph is left deployed"
