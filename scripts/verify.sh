#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")/.."
python3 verification/check.py
export LEAN_NUM_THREADS=${LEAN_NUM_THREADS:-2}
lake build
lake build verification.Check
mkdir -p .lake/release-verification
lake env lean -DautoImplicit=false verification/Check.lean 2>&1 | tee .lake/release-verification/axioms.log
python3 verification/check.py --axiom-log .lake/release-verification/axioms.log
