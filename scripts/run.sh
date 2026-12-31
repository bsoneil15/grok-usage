#!/bin/bash
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
APP="$ROOT/build/GrokUsage.app"

if [[ "$(uname -s)" != "Darwin" ]]; then
  echo "Grok Usage is a Mac menu bar app. Launch it on a Mac." >&2
  exit 1
fi

if [[ ! -d "$APP" ]]; then
  "$ROOT/scripts/build.sh"
fi

open "$APP"
echo "Grok Usage is in the menu bar. There is no Dock icon."
