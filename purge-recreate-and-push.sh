#!/usr/bin/env bash
set -euo pipefail

REPO="${1:-pankaj28843/headroom-runtime-assets}"
echo "This deletes and recreates https://github.com/$REPO before pushing the current tree." >&2
echo "Run from a freshly prepared local mirror workdir. Requires gh auth and repo delete rights." >&2
gh repo delete "$REPO" --yes 2>/dev/null || true
gh repo create "$REPO" --public --description "7z mirror of Headroom runtime assets for local litellm-proxy"
git remote remove origin 2>/dev/null || true
git remote add origin "https://github.com/$REPO.git"
git push -u origin main
