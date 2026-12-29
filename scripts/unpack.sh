#!/bin/bash
set -euxo pipefail
zstd -d -c "$GITHUB_WORKSPACE/state/cef.tar.zst" | tar -C "$HOME" -xf -
rm -rf "$GITHUB_WORKSPACE/state"
df -h /
