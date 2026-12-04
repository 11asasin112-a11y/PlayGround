#!/usr/bin/env bash
set -euo pipefail

PROJECT_DIR="${PROJECT_DIR:-$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)}"
OPENCODE_WEB_DIR="${OPENCODE_WEB_DIR:-/home/runner/work/_temp/omgithub-web}"
PORT="${PORT:-3000}"
export PROJECT_DIR OPENCODE_WEB_DIR PORT
cd "$PROJECT_DIR"
run() { /usr/bin/time -p "$@"; }

if [[ -f package.json ]]; then
  if [[ -f package-lock.json ]]; then
    run npm ci --no-audit --no-fund
  else
    run npm install --no-audit --no-fund
  fi
fi
run node "$PROJECT_DIR/build.mjs"
run mkdir -p "$OPENCODE_WEB_DIR"
run node --input-type=module -e 'import {writeFileSync} from "node:fs"; import {resolve} from "node:path"; writeFileSync(process.argv[1], JSON.stringify({project: resolve(process.argv[2]), directory: resolve(process.argv[3])}))' "$OPENCODE_WEB_DIR/deployment-output.json" "$PROJECT_DIR" "$PROJECT_DIR/dist"
run node "$PROJECT_DIR/build.mjs" --serve
