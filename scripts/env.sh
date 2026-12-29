# Shared settings for every part of the build.
export W="$HOME/cef"                         # same path in every job (ninja files keep it)
export CEF_BRANCH=8078
export CEF_COMMIT=ee5e2fa6b9f1e76853dbb0e88f866bbbca58ee78   # CEF 156.0.35 (Chromium 156.0.8078.149)
export OUT=out/Release_GN_x64
export GN_OUT_CONFIGS=Release_GN_x64
# The only real change from the official CEF build: H.264/AAC (proprietary codecs).
# Non-official (no ThinLTO) so it links within a free runner's 14 GB.
export GN_DEFINES="proprietary_codecs=true ffmpeg_branding=Chrome is_official_build=false symbol_level=0 blink_symbol_level=0 v8_symbol_level=0 chrome_pgo_phase=0 use_siso=false use_clang_modules=false use_unified_system_module=false"
export PATH="$W/depot_tools:$PATH"
export DEPOT_TOOLS_UPDATE=0
