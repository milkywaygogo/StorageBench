#!/usr/bin/env bash
# One full 3FS cycle for a deploy profile: (optional build) -> teardown -> deploy -> fio suite
# with 8 and 64 jobs -> storage stage breakdown.
#   bench/run_3fs_profile.sh tcp-inline [git-ref-to-build]
# The profile is ansible/playbooks/vars/3fs-<profile>.yml; results land in
# bench/results/3fs-<profile>{,-jobs64}/ and logs in bench/logs/.
set -euo pipefail
P=${1:?usage: $0 <profile> [git ref to build first]}; REF=${2:-}
cd "$(dirname "$0")/../ansible"; L=../bench/logs; mkdir -p $L
run() { echo "== $*"; "$@" > "$L/$LOG.log" 2>&1 || { tail -30 "$L/$LOG.log"; exit 1; }; }
if [ -n "$REF" ]; then LOG=3fs-$P-build run ansible-playbook playbooks/3fs-build.yml -e threefs_ref="$REF"; fi
LOG=3fs-$P-teardown run ansible-playbook playbooks/3fs-teardown.yml -e confirm=yes
LOG=3fs-$P-deploy   run ansible-playbook playbooks/3fs-deploy.yml -e @playbooks/vars/3fs-$P.yml
LOG=bench-3fs-$P    run ansible-playbook playbooks/bench-fio.yml -e bench_label=3fs-$P -e bench_dir=/fsbench/3fs/bench
LOG=bench-3fs-$P-jobs64 run ansible-playbook playbooks/bench-fio.yml -e bench_label=3fs-$P-jobs64 -e bench_dir=/fsbench/3fs/bench -e bench_jobs=64 -e bench_file_gb=1
for l in 3fs-$P 3fs-$P-jobs64; do LOG=stages-$l run ansible-playbook playbooks/3fs-stages.yml -e bench_label=$l; done
grep -h "^| 0" ../bench/results/3fs-$P/summary.md; echo; grep -h "^| 0" ../bench/results/3fs-$P-jobs64/summary.md
