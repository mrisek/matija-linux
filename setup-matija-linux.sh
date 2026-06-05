#!/usr/bin/env bash
set -e

PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "=================================="
echo " Matija Linux Setup"
echo "=================================="
echo

echo "1/5 Instalacija paketa..."
"$PROJECT_DIR/scripts/install-packages.sh"

echo
echo "2/5 Old laptop optimizacije..."
"$PROJECT_DIR/scripts/old-laptop-tweaks.sh"

echo
echo "3/5 Branding..."
"$PROJECT_DIR/scripts/apply-branding.sh"

echo
echo "4/5 Cleanup..."
"$PROJECT_DIR/scripts/matija-cleanup.sh"

echo
echo "5/5 Health check..."
"$PROJECT_DIR/scripts/matija-health-check.sh" | tee "$PROJECT_DIR/docs/health-check-latest.txt"

echo
echo "=================================="
echo " Matija Linux setup završen"
echo " Restart je preporučen."
echo "=================================="
