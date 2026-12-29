#!/usr/bin/env bash
set -euo pipefail
[ -f AGENTS.md ] || { echo "ERROR: AGENTS.md missing."; exit 1; }
LINES=$(wc -l < AGENTS.md)
[ "$LINES" -lt 100 ] || { echo "ERROR: AGENTS.md has $LINES lines (must be < 100)."; exit 1; }
for f in package.json vite.config.js tsconfig.json tailwind.config.js; do
  [ ! -f "$f" ] || { echo "ERROR: Forbidden bundler artifact: $f"; exit 1; }
done
echo "OK: AGENTS.md ($LINES lines) and zero-build guardrails passed."
