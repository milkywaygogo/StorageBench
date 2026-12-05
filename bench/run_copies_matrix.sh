#!/usr/bin/env bash
# Runs for the equal-copies comparison (bench/README.md, "Same number of copies"):
#   CephFS tuned with 1 copy, and (only with a BeeGFS licence, see below) BeeGFS tuned with
#   buddy mirroring (2 copies), each with 8 and 64 fio jobs. The matching 3FS run is
#   bench/run_3fs_profile.sh tcp-inline-wide-conn8-1copy
# Takes about an hour. Tears down 3FS first (the three systems share the data disks) and
# leaves nothing deployed.
#   bench/run_copies_matrix.sh
# Full Ansible output goes to bench/logs/ (not tracked by Git).
set -euo pipefail
cd "$(dirname "$0")/../ansible"
LOGS=../bench/logs; mkdir -p "$LOGS"
step() { # name, ansible-playbook arguments...
	local name=$1; shift
	echo "$(date +%T) start  $name"
	if ! ansible-playbook "$@" > "$LOGS/$name.log" 2>&1; then
		echo "$(date +%T) FAILED $name (see bench/logs/$name.log)"; grep -E "^(fatal|failed)" "$LOGS/$name.log" | cut -c1-600 | head -3; exit 1
	fi
	echo "$(date +%T) done   $name"
}
cycle() { # file system (ceph|beegfs), profile, label, mount
	local fs=$1 profile=$2 label=$3 dir=$4/bench
	step "$fs-deploy-$profile" "playbooks/$fs-deploy.yml" -e "@playbooks/vars/$fs-$profile.yml"
	step "bench-$label" playbooks/bench-fio.yml -e bench_label="$label" -e bench_dir="$dir"
	step "bench-$label-jobs64" playbooks/bench-fio.yml -e bench_label="$label-jobs64" -e bench_dir="$dir" -e bench_jobs=64 -e bench_file_gb=1
	step "$fs-teardown" "playbooks/$fs-teardown.yml" -e confirm=yes
}
step 3fs-teardown playbooks/3fs-teardown.yml -e confirm=yes
cycle ceph   tuned-1copy  cephfs-tuned-1copy  /fsbench/cephfs
# BeeGFS 8 refuses buddy mirroring without a licence certificate, so this cycle fails at deploy
# on an unlicensed cluster. Enable it once a licence is loaded:
#   RUN_BEEGFS_MIRROR=1 bench/run_copies_matrix.sh
if [ "${RUN_BEEGFS_MIRROR:-0}" = 1 ]; then cycle beegfs tuned-mirror beegfs-tuned-mirror /fsbench/beegfs; fi
echo "$(date +%T) matrix complete; nothing is left deployed"
