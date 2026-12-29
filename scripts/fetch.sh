#!/bin/bash
# Part 1: download depot_tools, CEF and Chromium (no history) and generate the ninja files.
set -euxo pipefail
source "$(dirname "$0")/env.sh"
mkdir -p "$W" && cd "$W"
curl -fsSL "https://raw.githubusercontent.com/chromiumembedded/cef/$CEF_COMMIT/tools/automate/automate-git.py" -o automate-git.py
python3 automate-git.py --download-dir="$W" --depot-tools-dir="$W/depot_tools" \
  --branch="$CEF_BRANCH" --checkout="$CEF_COMMIT" --x64-build --no-debug-build \
  --no-build --no-distrib --no-chromium-history
cd "$W/chromium/src/cef"
python3 tools/gclient_hook.py
cat "$W/chromium/src/$OUT/args.gn"
du -sh "$W/chromium/src" "$W/chromium/src/.git" "$W/depot_tools" || true
df -h /
