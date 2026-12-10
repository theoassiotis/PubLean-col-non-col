#!/usr/bin/env bash
# The outer container provides read-only inputs and no network. Comparator
# itself still runs the kernels in Bubblewrap with its default sandbox.
set -euo pipefail
group=${1:?expected core or sine}
run=/out
checks=/project/comparators/$group
export PATH=/toolchain/bin:/usr/bin:/bin
export LEAN_NUM_THREADS=2 LEAN_ABORT_ON_PANIC=1
export TMPDIR=/tmp
ulimit -s 65536

record() {
  local label=$1 status=0
  shift
  printf '\n[%s]\n' "$label"
  "$@" || status=$?
  printf '[%s exit=%s]\n' "$label" "$status"
  return "$status"
}

lean --version
bwrap --version
record 'Bubblewrap namespace probe' bwrap --ro-bind / / \
  --tmpfs /home --tmpfs /root --tmpfs /run/user --tmpfs /tmp --dir /tmp/home \
  --dev /dev --proc /proc --clearenv --tmpfs /run --tmpfs /var \
  --setenv HOME /tmp/home --unshare-all --die-with-parent --new-session \
  --chdir /tmp -- /bin/true

cd /project
base_path=$(lake env printenv LEAN_PATH)
export LEAN_PATH=$run:$base_path

# These built-ins mirror Lake.CLI.Check at the locked Lean revision.
builtin=(Quot Quot.mk Quot.lift Quot.ind
  Nat.add Nat.sub Nat.mul Nat.pow Nat.gcd Nat.div Nat.mod Nat.beq Nat.ble
  Nat.land Nat.lor Nat.xor Nat.shiftLeft Nat.shiftRight
  String.ofList Char.ofNat List eagerReduce Nat String String.mk Char
  optParam autoParam semiOutParam outParam)
# The runner derives the named declarations and axioms from the mounted config.
mapfile -t targets < "$run/targets"
for module in Challenge Solution; do
  record "$module elaboration" lean -DautoImplicit=false --root="$checks" \
    -o "$run/$module.olean" "$checks/$module.lean"
  record "$module export" bash -c 'leanexport "$1" -- "${@:2}" > "/out/$1.ndjson"' \
    _ "$module" "${targets[@]}" "${builtin[@]}"
done

# These commands use the exported challenge and solution made in this same run.
# No .olean from either is loaded into Lake's comparator process.
record 'Comparator and bundled kernels' timeout 75m lake comparator --paranoid \
  --config "$checks/comparator.json" \
  --challenge-from-export "$run/Challenge.ndjson" \
  --solution-from-export "$run/Solution.ndjson"
