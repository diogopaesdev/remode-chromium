#!/bin/bash
# Save the whole tree (source + build so far) for the next job.
set -euxo pipefail
source "$(dirname "$0")/env.sh"
mkdir -p "$GITHUB_WORKSPACE/state"
tar -C "$HOME" -cf - cef | zstd -T0 -3 -o "$GITHUB_WORKSPACE/state/cef.tar.zst"
ls -lh "$GITHUB_WORKSPACE/state"
