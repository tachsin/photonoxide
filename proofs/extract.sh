#!/usr/bin/env bash
# The Lean model of the Rust the proofs are about, made again: Charon extracts the items below
# from the photonoxide crate, Aeneas translates them to Lean, and the result replaces
# proofs/Photonoxide/Cells.lean (README.md). `just proofs-extract` runs it; CI runs it to check
# the committed model is current.
#
# CHARON and AENEAS name the two programs (else `charon` and `aeneas` on PATH); they must be the
# versions pinned here, the ones README.md names, or the script stops. Charon builds the crate
# with its own nightly Rust, in $CARGO_TARGET_DIR (else target/charon).
#
# Bash only, no Python (AGENTS.md).
set -euo pipefail

# Charon's commit is the one Aeneas's own charon-pin names at Aeneas's.
charon_version="0.1.343 (bea3fcc27f625ee05ffe2a1acd1d761e8d2f32b9)"
aeneas_version="aeneas nightly-2026.12.17-ab0f217"
# the items extracted, and every item they use
start_from="crate::fdtd::cells"

root=$(cd "$(dirname "$0")/.." && pwd)
charon=${CHARON:-charon}
aeneas=${AENEAS:-aeneas}

have=$("$charon" version)
if [ "$have" != "$charon_version" ]; then
  echo "proofs/extract.sh: Charon $charon_version is pinned, $charon is $have" >&2
  exit 1
fi
have=$("$aeneas" -version)
if [ "$have" != "$aeneas_version" ]; then
  echo "proofs/extract.sh: $aeneas_version is pinned, $aeneas is $have" >&2
  exit 1
fi

out=$(mktemp -d)
trap 'rm -rf "$out"' EXIT
(
  cd "$root"
  CARGO_TARGET_DIR=${CARGO_TARGET_DIR:-$root/target/charon} \
    "$charon" cargo --preset=aeneas --start-from "$start_from" --dest-file "$out/Cells.llbc" -- --lib
)
"$aeneas" -backend lean -no-progress-bar -abort-on-error -dest "$out" "$out/Cells.llbc" >&2
{
  echo "-- Made by \`just proofs-extract\` (proofs/extract.sh) from src/fdtd/cells.rs, with"
  echo "-- Charon $charon_version"
  echo "-- and $aeneas_version."
  echo "-- Never edit it by hand: change the Rust and run the recipe again (proofs/README.md)."
  cat "$out/Cells.lean"
} > "$root/proofs/Photonoxide/Cells.lean"
echo "proofs/Photonoxide/Cells.lean: made from src/fdtd/cells.rs"
