#!/usr/bin/env bash

PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

clear

echo "=================================="
echo " Dobrodošao u Matija Linux"
echo "=================================="
echo

if [ -f "$PROJECT_DIR/config/matija-release" ]; then
  source "$PROJECT_DIR/config/matija-release"
  echo "$NAME $VERSION"
  echo "Baza: $BASE"
  echo "Desktop: $DESKTOP"
  echo "Cilj: $TARGET"
fi

echo
echo "Dostupni alati:"
echo

echo "  ./scripts/matija-info.sh"
echo "    Prikazuje informacije o sustavu."

echo
echo "  ./scripts/matija-health-check.sh"
echo "    Provjerava boot time, RAM, disk i SMART status."

echo
echo "  ./scripts/matija-cleanup.sh"
echo "    Čisti cache i nepotrebne pakete."

echo
echo "  ./scripts/old-laptop-tweaks.sh"
echo "    Optimizira sustav za stariji laptop."

echo
echo "  ./setup-matija-linux.sh"
echo "    Pokreće cijeli Matija Linux setup."

echo
echo "Projektni direktorij:"
echo "  $PROJECT_DIR"

echo
echo "=================================="
