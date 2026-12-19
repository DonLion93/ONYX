#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
UPSTREAM="$ROOT/upstream/tor-browser-build"
OUT="$ROOT/artifacts"

if [[ ! -d "$UPSTREAM" ]]; then
  echo "Missing upstream checkout. Run scripts/bootstrap-upstream.sh first." >&2
  exit 1
fi

mkdir -p "$OUT"
cd "$UPSTREAM"

# Verify this target against the current Tor Browser Build documentation.
export RBM_NO_DEBUG=1

# Select exactly one Android ABI. The explicit browser-single-platform and
# browser-android-aarch64 targets prevent RBM from defaulting to ARMv7.
./rbm/rbm build release --target no_containers --target testbuild --target browser-single-platform --target browser-android-aarch64 --target torbrowser

echo "Searching upstream output for APK artifacts..."
mapfile -t apks < <(find "$UPSTREAM" -type f -name '*.apk' -print)
if (( ${#apks[@]} == 0 )); then
  echo "No APK found. Inspect upstream build output and current target documentation." >&2
  exit 1
fi

for apk in "${apks[@]}"; do
  cp -v "$apk" "$OUT/"
done

echo "Copied ${#apks[@]} APK file(s) to $OUT"
