#!/usr/bin/env bash
set -euo pipefail

DEST="${1:-./extracted}"
SEVEN_ZIP="$(command -v 7z || command -v 7zz || command -v 7za || true)"
if [[ -z "$SEVEN_ZIP" ]]; then
  echo "7z is required. Install it with: brew install p7zip" >&2
  exit 1
fi

rm -rf "$DEST"
mkdir -p "$DEST"
"$SEVEN_ZIP" x -y -o"$DEST" "headroom-runtime-assets.7z.001"
echo "Extracted Headroom runtime assets to $DEST"
