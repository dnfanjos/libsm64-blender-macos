#!/bin/bash
# macOS/Linux equivalent of build-zip.bat. The zip has a top-level libsm64-blender/ folder,
# which Blender 4.x needs to install it as a legacy add-on.
set -euo pipefail
cd "$(dirname "$0")"
STAGE="$(mktemp -d)"
mkdir "$STAGE/libsm64-blender"
cp -R lib "$STAGE/libsm64-blender/lib"
cp ./*.py "$STAGE/libsm64-blender/"
rm -f libsm64-blender.zip
(cd "$STAGE" && zip -qr "$OLDPWD/libsm64-blender.zip" libsm64-blender -x '*__pycache__*' -x '*.DS_Store')
rm -rf "$STAGE"
echo "Created libsm64-blender.zip"
