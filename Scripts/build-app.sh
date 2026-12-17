#!/bin/bash
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
APP="$ROOT/.build/Gastropod.app"

if [[ "$(uname -s)" != "Darwin" ]]; then
  echo "Gastropod's AppKit/Touch Bar app must be built on macOS." >&2
  exit 2
fi
command -v swiftc >/dev/null || { echo "Install Xcode Command Line Tools first (xcode-select --install)." >&2; exit 2; }
mkdir -p "$APP/Contents/MacOS" "$APP/Contents/Resources"
cp "$ROOT/Resources/Gastropod/GastropodLogo.png" "$APP/Contents/Resources/GastropodLogo.png"
cp "$ROOT/Resources/Info.plist" "$APP/Contents/Info.plist"
swiftc -O -target x86_64-apple-macosx13.0 \
  -framework AppKit -framework Security -framework CryptoKit -framework CoreAudio -framework CoreGraphics \
  "$ROOT"/Sources/Gastropod/*.swift \
  -o "$APP/Contents/MacOS/Gastropod"
codesign --force --deep --sign - "$APP"
echo "Built $APP for Intel macOS (ad-hoc signed; not notarized)."
