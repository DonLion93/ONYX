#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"

git status --short
git remote -v

echo "ONYX repository initialized."
echo "Review README.md before bootstrapping the upstream build."
