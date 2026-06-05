#!/usr/bin/env bash
set -e

PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
PACKAGE_LIST="$PROJECT_DIR/config/packages.list"

echo "== Matija Linux: instalacija paketa =="
"$PROJECT_DIR/scripts/wait-for-apt.sh"

if [ ! -f "$PACKAGE_LIST" ]; then
  echo "Greška: ne postoji $PACKAGE_LIST"
  exit 1
fi

sudo apt update
sudo apt full-upgrade -y

echo "Instaliram pakete iz $PACKAGE_LIST..."
xargs -a "$PACKAGE_LIST" sudo apt install -y

sudo apt autoremove --purge -y
sudo apt clean

echo "Gotovo."
