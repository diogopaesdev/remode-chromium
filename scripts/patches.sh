#!/bin/bash
# Small source fixes so Chromium 156 builds with the macOS 15.5 SDK (Xcode 16.4) instead of SDK 26.
# Each fix is idempotent: it runs at the start of every part, so fixes pushed mid-chain are picked up.
set -euxo pipefail
source "$(dirname "$0")/env.sh"
cd "$W/chromium/src"
# posix_spawn_file_actions_addchdir is new in SDK 26; the _np form exists since macOS 10.15
sed -i '' 's/posix_spawn_file_actions_addchdir(/posix_spawn_file_actions_addchdir_np(/' base/process/launch_mac.cc
# Two more names that only exist in the SDK 26 headers, replaced everywhere they appear in Chromium's own code
for f in $(grep -rlE 'kCGImageByteOrder32Host|\.CGDirectDisplayID([^A-Za-z0-9_]|$)' --include='*.mm' --include='*.cc' --include='*.h' --include='*.m' \
           base cc chrome components content gpu media net services skia third_party/blink ui cef 2>/dev/null); do
  sed -i '' -E -e 's/kCGImageByteOrder32Host/kCGBitmapByteOrder32Host/g' \
    -e 's/([A-Za-z_][A-Za-z0-9_]*)\.CGDirectDisplayID([^A-Za-z0-9_]|$)/[[\1.deviceDescription objectForKey:@"NSScreenNumber"] unsignedIntValue]\2/g' "$f"
  echo "patched $f"
done
