#!/bin/bash
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"

if [[ "$(uname -s)" != "Darwin" ]]; then
  echo "Grok Usage is a Mac menu bar app. Build it on a Mac." >&2
  exit 1
fi

if ! command -v swift >/dev/null 2>&1; then
  echo "The Swift toolchain is missing. Install Apple's Command Line Tools, then run this again:" >&2
  echo "  xcode-select --install" >&2
  exit 1
fi

swift build -c release --product GrokUsage

BIN_DIR="$(swift build -c release --show-bin-path)"
APP="$ROOT/build/GrokUsage.app"
rm -rf "$APP"
mkdir -p "$APP/Contents/MacOS" "$APP/Contents/Resources"
cp "$BIN_DIR/GrokUsage" "$APP/Contents/MacOS/GrokUsage"
cp "$ROOT/Config/GrokUsage-Info.plist" "$APP/Contents/Info.plist"
printf 'APPL????' > "$APP/Contents/PkgInfo"

if command -v codesign >/dev/null 2>&1; then
  codesign --force --sign - "$APP" >/dev/null
fi

echo "Built $APP"
echo "Launch it with ./scripts/run.sh"
