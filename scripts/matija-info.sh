#!/usr/bin/env bash

PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
RELEASE_FILE="$PROJECT_DIR/config/matija-release"

echo "=================================="
echo " Matija Linux Info"
echo "=================================="

if [ -f "$RELEASE_FILE" ]; then
  cat "$RELEASE_FILE"
else
  echo "Nema release datoteke."
fi

echo
echo "Host:"
hostnamectl

echo
echo "Kernel:"
uname -r
