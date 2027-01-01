#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")/.."

pick_simulator() {
  local booted
  booted="$(xcrun simctl list devices available | grep -E "iPhone .*\(Booted\)" | head -n 1 | sed -E 's/.*\(([0-9A-F-]+)\).*\(Booted\).*/\1/' || true)"
  if [ -n "$booted" ]; then
    echo "$booted"
    return 0
  fi

  local any_iphone
  any_iphone="$(xcrun simctl list devices available | grep -E "iPhone .*\((Shutdown|Booted)\)" | head -n 1 | sed -E 's/.*\(([0-9A-F-]+)\).*/\1/' || true)"
  if [ -n "$any_iphone" ]; then
    echo "$any_iphone"
    return 0
  fi

  echo "No available iPhone simulator found." >&2
  return 1
}

SIM_ID="$(pick_simulator)"
echo "Using iOS Simulator: $SIM_ID"

xcodebuild test \
  -project Githubgenics.xcodeproj \
  -scheme Githubgenics \
  -destination "platform=iOS Simulator,id=$SIM_ID"
