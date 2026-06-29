#!/bin/sh
set -e

echo "Installing Flutter for Xcode Cloud..."
git clone https://github.com/flutter/flutter.git --depth 1 -b stable "$CI_WORKSPACE/flutter"
export PATH="$CI_WORKSPACE/flutter/bin:$PATH"

flutter --version
flutter pub get

echo "Preparing iOS build settings..."
flutter build ios --release --no-codesign --config-only
