#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
UPSTREAM="$ROOT/upstream/tor-browser-build"

if ! command -v git >/dev/null 2>&1; then
  echo "git is required." >&2
  exit 1
fi

mkdir -p "$ROOT/upstream"
if [[ ! -d "$UPSTREAM/.git" ]]; then
  git clone https://gitlab.torproject.org/tpo/applications/tor-browser-build.git "$UPSTREAM"
else
  git -C "$UPSTREAM" fetch --all --tags
fi

cd "$UPSTREAM"
echo "Checking upstream submodule instructions..."
if make -n submodule-update >/dev/null 2>&1; then
  make submodule-update
else
  echo "No make submodule-update target found. Follow current upstream build docs." >&2
  exit 1
fi

echo "Upstream checkout ready at: $UPSTREAM"
