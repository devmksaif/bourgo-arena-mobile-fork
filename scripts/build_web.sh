#!/bin/bash
set -e

echo "==> Installing Flutter SDK..."
if [ ! -d "/tmp/flutter" ]; then
  git clone --depth 1 -b stable https://github.com/flutter/flutter.git /tmp/flutter
fi
export PATH="/tmp/flutter/bin:$PATH"

echo "==> Building Flutter web app..."
flutter clean
flutter pub get

DART_DEFINES=""
add_define() {
  local key="$1"
  local value="$2"
  if [ -n "$value" ]; then
    DART_DEFINES="$DART_DEFINES --dart-define=$key=$value"
  fi
}

add_define "BASE_URL" "${BASE_URL}"
add_define "API_TIMEOUT" "${API_TIMEOUT}"
add_define "APP_NAME" "${APP_NAME}"
add_define "APP_VERSION" "${APP_VERSION}"
add_define "FIREBASE_API_KEY" "${FIREBASE_API_KEY}"
add_define "FIREBASE_APP_ID" "${FIREBASE_APP_ID}"
add_define "FIREBASE_MESSAGING_SENDER_ID" "${FIREBASE_MESSAGING_SENDER_ID}"
add_define "FIREBASE_PROJECT_ID" "${FIREBASE_PROJECT_ID}"
add_define "DEEPL_API_KEY" "${DEEPL_API_KEY}"

# Always set APP_ENV to testing to avoid production auth issues
DART_DEFINES="$DART_DEFINES --dart-define=APP_ENV=testing"

flutter build web --release $DART_DEFINES

echo "==> Build complete! Output in build/web/"
