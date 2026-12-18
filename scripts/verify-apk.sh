#!/usr/bin/env bash
set -euo pipefail

if [[ $# -lt 1 ]]; then
  echo "Usage: $0 path/to/app.apk" >&2
  exit 2
fi
APK="$1"
[[ -f "$APK" ]] || { echo "APK not found: $APK" >&2; exit 1; }

if command -v apksigner >/dev/null 2>&1; then
  apksigner verify --verbose --print-certs "$APK"
else
  echo "apksigner not found; install Android build-tools to verify APK signature." >&2
  exit 1
fi

if command -v unzip >/dev/null 2>&1; then
  echo "Native ABI entries:"
  unzip -l "$APK" | grep -E 'lib/(arm64-v8a|armeabi-v7a|x86_64)/' || true
else
  echo "unzip not found; skipping ABI listing." >&2
fi
