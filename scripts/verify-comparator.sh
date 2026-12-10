#!/usr/bin/env bash
set -euo pipefail
root=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)
cd "$root"
suite=${1:-core}
[[ "$suite" == core || "$suite" == sine ]]
[[ $# -le 1 ]]
python3 verification/check.py
export LEAN_NUM_THREADS=${LEAN_NUM_THREADS:-2}
lake build
if [[ "$suite" == sine ]]; then lake build verification.TailCollisionHandoff; fi
image=debian@sha256:8aa5a7bf5a1955bddbe7d74fcdd0b91ab30e74362a8b73af672b0481b35b44a0
mkdir -p .lake/release-verification
run=$(mktemp -d "$root/.lake/release-verification/$suite.XXXXXX")
jq -r '.theorem_names[], .permitted_axioms[]' "comparators/$suite/comparator.json" > "$run/targets"
toolchain=$(lean --print-prefix)
lean --version | grep -F 'c9afcddf514a6772bd4d649f7cfc04eff0b9f15e'
echo "Evidence directory $run"
set +e
docker run --rm --network none --read-only --cap-drop ALL \
  --security-opt=no-new-privileges --security-opt=seccomp=unconfined \
  --security-opt=systempaths=unconfined \
  --user "$(id -u):$(id -g)" --cpus=2 --memory=10g --pids-limit=256 \
  --tmpfs /tmp:rw,nosuid,nodev,size=1g --tmpfs /run/user:ro,nosuid,nodev,size=1m \
  --mount "type=bind,src=$toolchain,dst=/toolchain,readonly" \
  --mount "type=bind,src=$root,dst=/project,readonly" \
  --mount "type=bind,src=$run,dst=/out" \
  --mount "type=bind,src=$(command -v bwrap),dst=/usr/bin/bwrap,readonly" \
  --mount "type=bind,src=${COMPARATOR_GIT_EXE:-/usr/bin/git},dst=/usr/bin/git,readonly" \
  "$image" bash /project/scripts/comparator-sandbox.sh "$suite" 2>&1 | tee "$run/comparator.log"
status=${PIPESTATUS[0]}
set -e
printf 'container exit=%s\n' "$status" | tee -a "$run/comparator.log"
exit "$status"
