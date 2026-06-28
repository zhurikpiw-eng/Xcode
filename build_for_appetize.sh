#!/usr/bin/env bash
set -euo pipefail

xcodebuild \
  -project TextPad.xcodeproj \
  -scheme TextPad \
  -configuration Release \
  -sdk iphonesimulator \
  -destination 'generic/platform=iOS Simulator' \
  -derivedDataPath build \
  CODE_SIGNING_ALLOWED=NO

cd build/Build/Products/Release-iphonesimulator
zip -r "../../../TextPad-Appetize.zip" TextPad.app

echo "Built: build/TextPad-Appetize.zip"
