#!/bin/bash
# Small source fixes so Chromium 156 builds with the macOS 15.5 SDK (Xcode 16.4) instead of SDK 26.
# Each fix is idempotent: it runs at the start of every part, so fixes pushed mid-chain are picked up.
set -euxo pipefail
source "$(dirname "$0")/env.sh"
cd "$W/chromium/src"
# posix_spawn_file_actions_addchdir is new in SDK 26; the _np form exists since macOS 10.15
sed -i '' 's/posix_spawn_file_actions_addchdir(/posix_spawn_file_actions_addchdir_np(/' base/process/launch_mac.cc
