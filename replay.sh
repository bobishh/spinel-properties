#!/bin/bash
set -eu
cd "$(dirname "$0")"
: "${AOT:?Set AOT to the path of bin/spinel}"
: "${FLUXPINEL:?Set FLUXPINEL to the path of the Fluxpinel executable}"
export AOT FLUXPINEL
export CASES=${CASES:-1000} SEED=${SEED:-20270102}
export CARGO_TARGET_DIR="${CARGO_TARGET_DIR:-$PWD/.work/target}"
export EXACT_ENCODING="${EXACT_ENCODING:-1}"
export STRICT="${STRICT:-1}"
RUBY=$(command -v "${RUBY:-ruby}") || { echo 'Cannot locate CRuby' >&2; exit 2; }
export RUBY
export PATH="$(dirname "$RUBY"):$PATH"
export REPORTS="${REPORTS:-$PWD/.work/replays}"
if [[ $# == 0 ]]; then set -- --all; fi
cargo build --release --locked
runner="$CARGO_TARGET_DIR/release/spinel-properties"
"$runner" --check-versions
aot_rc=0
flux_rc=0
( unset FLUXPINEL; SPINEL="$PWD/promote.sh" REPORTS="$REPORTS/aot" "$runner" "$@" ) || aot_rc=$?
REPORTS="$REPORTS/flux" "$runner" "$@" || flux_rc=$?
exit "$((aot_rc > flux_rc ? aot_rc : flux_rc))"
