#!/usr/bin/env bash
# Build dist/grow-coach.zip for upload to Claude.ai.
# The skill folder itself is the top level of the archive.
set -euo pipefail

root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
out="${1:-$root/dist/grow-coach.zip}"

"$root/scripts/validate.sh"
mkdir -p "$(dirname "$out")"
rm -f "$out"

cd "$root/skills"
if command -v zip >/dev/null 2>&1; then
  zip -qr "$out" grow-coach
else
  python3 -m zipfile -c "$out" grow-coach
fi
echo "Built $out"
