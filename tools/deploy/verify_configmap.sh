#!/usr/bin/env bash
set -euo pipefail
f="$1"
test -f "$f" || { echo "missing: $f" >&2; exit 1; }
grep -q '^kind: ConfigMap$' "$f" || { echo "FAIL: not a ConfigMap: $f" >&2; exit 1; }
grep -q '^data:$'           "$f" || { echo "FAIL: no data section: $f" >&2; exit 1; }
echo "OK: $f"
