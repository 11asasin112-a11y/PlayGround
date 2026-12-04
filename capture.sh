#!/usr/bin/env bash
set -euo pipefail

: "${CAPTURE_URL:?Set CAPTURE_URL to the exact preview URL}"
: "${CAPTURE_DIR:?Set CAPTURE_DIR to the evidence directory}"
RUNTIME_DIR="${RUNTIME_DIR:-/home/runner/work/_temp/omgithub-runtime}"
CAPTURE_SCRIPT="$RUNTIME_DIR/scripts/default-capture.mjs"
[[ -f "$CAPTURE_SCRIPT" ]] || { echo "Capture runtime is unavailable: $CAPTURE_SCRIPT" >&2; exit 75; }
run() { /usr/bin/time -p "$@"; }
export CAPTURE_URL CAPTURE_DIR
export CAPTURE_STRICT=1
export CAPTURE_READY_SELECTOR="${CAPTURE_READY_SELECTOR:-main}"
run mkdir -p "$CAPTURE_DIR"
run rm -f "$CAPTURE_DIR/final-desktop.png" "$CAPTURE_DIR/final-mobile.png"
run node "$CAPTURE_SCRIPT"
for image in "$CAPTURE_DIR/final-desktop.png" "$CAPTURE_DIR/final-mobile.png"; do
  [[ -s "$image" ]] || { echo "Capture output is missing or empty: $image" >&2; exit 1; }
done
