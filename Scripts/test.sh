#!/bin/bash
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
if [[ "$(uname -s)" != "Darwin" ]]; then
  echo "Swift regression tests require macOS (AppKit, Foundation, Security, CryptoKit)." >&2
  exit 2
fi
mkdir -p "$ROOT/.build/tests"
cp "$ROOT/Resources/Gastropod/GastropodLogo.png" "$ROOT/.build/tests/GastropodLogo.png"
swiftc -parse-as-library -framework AppKit -framework Security -framework CryptoKit -framework CoreAudio -framework CoreGraphics \
  "$ROOT/Sources/Gastropod/GatewayClient.swift" \
  "$ROOT/Sources/Gastropod/DeviceIdentity.swift" \
  "$ROOT/Sources/Gastropod/KeychainStore.swift" \
  "$ROOT/Sources/Gastropod/SystemControls.swift" \
  "$ROOT/Sources/Gastropod/MetricVisuals.swift" \
  "$ROOT/Sources/Gastropod/PreferencesMigration.swift" \
  "$ROOT/Sources/Gastropod/TouchBarPageView.swift" \
  "$ROOT/Sources/Gastropod/GastropodIcon.swift" \
  "$ROOT/Sources/Gastropod/TouchBarPresenter.swift" \
  "$ROOT/Tests/RegressionTests.swift" \
  -o "$ROOT/.build/tests/regressions"
"$ROOT/.build/tests/regressions"
