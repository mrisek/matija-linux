#!/usr/bin/env bash
set -e

PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "=================================="
echo " Matija Linux Setup"
echo "=================================="
echo

echo "1/4 Instalacija paketa..."
"$PROJECT_DIR/scripts/install-packages.sh"

echo
echo "2/4 Old laptop optimizacije..."
"$PROJECT_DIR/scripts/old-laptop-tweaks.sh"

echo
echo "3/4 Cleanup..."
"$PROJECT_DIR/scripts/matija-cleanup.sh"

echo
echo "4/4 Health check..."
"$PROJECT_DIR/scripts/matija-health-check.sh" | tee "$PROJECT_DIR/docs/health-check-latest.txt"

echo
echo "=================================="
echo " Matija Linux setup završen"
echo " Restart je preporučen."
echo "=================================="
