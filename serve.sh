#!/usr/bin/env bash
# Local preview for the Docsify site (no Node.js required).
set -euo pipefail

PORT="${1:-3000}"
DOCS_DIR="$(cd "$(dirname "$0")/docs" && pwd)"

if command -v node >/dev/null 2>&1 && command -v docsify >/dev/null 2>&1; then
  echo "Serving with docsify on http://localhost:${PORT}"
  exec docsify serve "$DOCS_DIR" -p "$PORT"
fi

if command -v python3 >/dev/null 2>&1; then
  echo "Serving with python3 on http://localhost:${PORT}"
  echo "(Docsify only needs a static file server; Node.js is not required.)"
  cd "$DOCS_DIR"
  exec python3 -m http.server "$PORT"
fi

echo "Error: install python3, or install Node.js and docsify-cli for local preview." >&2
exit 1
