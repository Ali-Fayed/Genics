#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")/.."

if [ -f Podfile ] && [ ! -d Pods ]; then
  pod install
fi

SIM_ID="$(
  xcrun simctl list devices available -j | /usr/bin/python3 -c '
import json, sys
data = json.load(sys.stdin)
devices = []
for runtime, items in data.get("devices", {}).items():
    if "iOS" not in runtime:
        continue
    for item in items:
        if item.get("isAvailable") and "iPhone" in item.get("name", ""):
            devices.append(item)
booted = [d for d in devices if d.get("state") == "Booted"]
pick = booted[0] if booted else (devices[0] if devices else None)
if not pick:
    sys.exit(1)
print(pick["udid"])
'
)"

if [ -z "$SIM_ID" ]; then
  echo "No available iPhone simulator found." >&2
  exit 1
fi

echo "Using simulator: $SIM_ID"

xcodebuild build \
  -workspace Githubgenics.xcworkspace \
  -scheme Githubgenics \
  -destination "platform=iOS Simulator,id=$SIM_ID" \
  CODE_SIGNING_ALLOWED=NO \
  IPHONEOS_DEPLOYMENT_TARGET=15.0 \
  -quiet
