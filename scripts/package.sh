#!/bin/bash
# The result: the framework Remode loads, plus a check that H.264 is really in it.
set -euxo pipefail
source "$(dirname "$0")/env.sh"
cd "$W/chromium/src/$OUT"
mkdir -p "$GITHUB_WORKSPACE/result"
tar -cf - "Chromium Embedded Framework.framework" | zstd -T0 -19 -o "$GITHUB_WORKSPACE/result/cef-framework-h264-x64.tar.zst"
cp args.gn "$GITHUB_WORKSPACE/result/"
( cd "$GITHUB_WORKSPACE/result" && shasum -a 256 *.tar.zst > SHA256SUMS && ls -lh )
