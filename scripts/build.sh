#!/bin/bash
# Compile until the job's time runs out; status=finished when the framework is built.
# -k 0 keeps going past failed files so one part shows every SDK problem at once.
set -uxo pipefail
source "$(dirname "$0")/env.sh"
start=$(cat "$GITHUB_WORKSPACE/epoch_job_start.txt")
# 6 h job limit: keep 55 min for packing and uploading the work so far
left=$(( 360*60 - 55*60 - $(date +%s) + start ))
echo "seconds left for compiling: $left"
cd "$W/chromium/src"
if [ "$left" -lt 600 ]; then echo "status=running" >> "$GITHUB_OUTPUT"; exit 0; fi
gtimeout -k 5m -s SIGTERM "${left}s" ninja -C "$OUT" -j 6 -k 0 cefsimple 2>&1 | tee "$GITHUB_WORKSPACE/ninja.log"
code=${PIPESTATUS[0]}
echo "=== failed files ==="; grep -E "^FAILED:|error:" "$GITHUB_WORKSPACE/ninja.log" | sort -u | head -200 || true
if [ $code -eq 124 ] || [ $code -eq 143 ]; then echo "status=running" >> "$GITHUB_OUTPUT"; exit 0; fi
if [ $code -ne 0 ]; then echo "status=failed" >> "$GITHUB_OUTPUT"; exit 0; fi
echo "status=finished" >> "$GITHUB_OUTPUT"
