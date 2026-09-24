#!/usr/bin/env bash
# Copy the root PROTOCOL.md into every skill, so each skill works when installed on its own.
# With --check, fail instead if any copy has drifted (for CI).
set -euo pipefail
root="$(cd "$(dirname "$0")/.." && pwd)"
status=0
for dir in "$root"/skills/*/; do
  if [[ "${1:-}" == "--check" ]]; then
    cmp -s "$root/PROTOCOL.md" "$dir/PROTOCOL.md" || { echo "drifted: ${dir#$root/}PROTOCOL.md"; status=1; }
  else
    cp "$root/PROTOCOL.md" "$dir/PROTOCOL.md"
  fi
done
exit $status
