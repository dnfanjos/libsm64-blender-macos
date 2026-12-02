#!/bin/bash
# Build libsm64 for macOS (universal arm64 + x86_64) and drop it into lib/.
# Needs: Xcode command line tools (xcode-select --install), python3, internet
# (the script downloads Mario's geometry from the n64decomp repo; no ROM needed to build).
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
WORK="${TMPDIR:-/tmp}/libsm64-build"
rm -rf "$WORK"
git clone --depth 1 https://github.com/libsm64/libsm64.git "$WORK"
cd "$WORK"
make lib
codesign --force --sign - dist/libsm64.dylib
cp dist/libsm64.dylib "$HERE/lib/libsm64.dylib"
xattr -dr com.apple.quarantine "$HERE/lib" 2>/dev/null || true
echo "Installed $HERE/lib/libsm64.dylib"
lipo -info "$HERE/lib/libsm64.dylib"
