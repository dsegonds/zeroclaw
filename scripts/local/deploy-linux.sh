#!/usr/bin/env bash
# deploy-linux.sh — cross-compile ZeroClaw for Linux x86_64 using cargo-zigbuild.
# Prints the output binary path on success. No file transfer or remote execution.
#
# Prerequisites:
#   mise install zig@0.15.2   (or: mise use -g zig@0.15.2)
#   cargo install cargo-zigbuild
#   rustup target add x86_64-unknown-linux-gnu

set -euo pipefail

TARGET="x86_64-unknown-linux-gnu"
PROFILE="release-fast"
BINARY="target/${TARGET}/${PROFILE}/zeroclaw"

# Auto-discover mise-managed zig if not on PATH and CARGO_ZIGBUILD_ZIG_PATH is not set
if ! command -v zig &>/dev/null && [ -z "${CARGO_ZIGBUILD_ZIG_PATH:-}" ]; then
  MISE_ZIG=$(compgen -G "$HOME/.local/share/mise/installs/zig/*/bin/zig" 2>/dev/null | sort -V | tail -1)
  if [ -n "${MISE_ZIG:-}" ]; then
    export CARGO_ZIGBUILD_ZIG_PATH="$MISE_ZIG"
    echo "==> Auto-discovered mise zig: ${MISE_ZIG}"
  else
    echo "Error: zig not found on PATH and no mise installation detected." >&2
    echo "Install with: mise install zig@0.15.2" >&2
    exit 1
  fi
fi

echo "==> Building ZeroClaw for Linux x86_64 (${TARGET})"
echo "    Profile: ${PROFILE} (codegen-units=8)"
echo ""

cargo zigbuild \
  --target "${TARGET}" \
  --profile "${PROFILE}" \
  --locked \
  -p zeroclawlabs

echo ""
echo "==> Build complete"
echo "    Binary: ${BINARY}"
ls -lh "${BINARY}"

# ELF format verification
if command -v file &>/dev/null; then
  echo ""
  echo "==> Binary format:"
  file "${BINARY}"
fi
