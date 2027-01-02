#!/bin/bash
set -euo pipefail

cd "$(dirname "$0")/.."

if [ ! -d "Pods" ]; then
  pod install
fi

RESULTS_DIR="${STACK_SMITH_RESULTS:-$(mktemp -d "${TMPDIR:-/tmp}/genics-results.XXXXXX")}"

SIM_ID="$(xcrun simctl list devices available | grep -E 'iPhone [0-9]+' | head -n 1 | sed -E 's/.*\(([A-F0-9-]+)\).*/\1/')"
if [ -z "$SIM_ID" ]; then
  echo "No available iPhone simulator found." >&2
  exit 1
fi

xcodebuild build \
  -workspace Githubgenics.xcworkspace \
  -scheme Githubgenics \
  -destination "platform=iOS Simulator,id=$SIM_ID" \
  -resultBundlePath "$RESULTS_DIR/build-main.xcresult"
