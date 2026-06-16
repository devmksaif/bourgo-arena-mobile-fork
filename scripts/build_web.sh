#!/bin/bash
set -e

echo "==> Installing Flutter SDK..."
if [ ! -d "/tmp/flutter" ]; then
  git clone --depth 1 -b stable https://github.com/flutter/flutter.git /tmp/flutter
fi
export PATH="/tmp/flutter/bin:$PATH"

flutter --version

echo "==> Creating .env.production from Vercel environment variables..."
{
  echo "BASE_URL=${BASE_URL:-https://bourgo-arena.free.laravel.cloud/api/v1}"
  echo "API_TIMEOUT=${API_TIMEOUT:-30000}"
  echo "APP_NAME=${APP_NAME:-Bourgo Arena}"
  echo "APP_VERSION=${APP_VERSION:-1.0.0}"
  echo "APP_ENV=production"
  echo "FIREBASE_API_KEY=${FIREBASE_API_KEY}"
  echo "FIREBASE_APP_ID=${FIREBASE_APP_ID}"
  echo "FIREBASE_MESSAGING_SENDER_ID=${FIREBASE_MESSAGING_SENDER_ID}"
  echo "FIREBASE_PROJECT_ID=${FIREBASE_PROJECT_ID}"
  echo "DEEPL_API_KEY=${DEEPL_API_KEY}"
} > .env.production

echo "==> Environment file content:"
cat .env.production | sed 's/\(FIREBASE_API_KEY=\|FIREBASE_APP_ID=\|FIREBASE_MESSAGING_SENDER_ID=\|FIREBASE_PROJECT_ID=\|DEEPL_API_KEY=\)[^ ]*/\1***REDACTED***/'

echo "==> Building Flutter web app..."
flutter clean
flutter pub get
flutter build web --release --dart-define-from-file=.env.production

echo "==> Build complete! Output in build/web/"
