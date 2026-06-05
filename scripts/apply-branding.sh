#!/usr/bin/env bash
set -e

PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
BRANDING_FILE="$PROJECT_DIR/branding/branding.conf"

echo "== Matija Linux Branding =="

if [ -f "$BRANDING_FILE" ]; then
  source "$BRANDING_FILE"
else
  echo "Greška: nema branding.conf"
  exit 1
fi

echo "Distro: $DISTRO_NAME"
echo "Version: $DISTRO_VERSION"
echo "Codename: $DISTRO_CODENAME"
echo "Desktop: $DEFAULT_DESKTOP"
echo "Language: $DEFAULT_LANGUAGE"
echo "Timezone: $DEFAULT_TIMEZONE"

echo
echo "Postavljam timezone..."
sudo timedatectl set-timezone "$DEFAULT_TIMEZONE"

echo
echo "Kreiram sistemsku branding mapu..."
sudo mkdir -p /usr/share/matija-linux
sudo mkdir -p /usr/share/matija-linux/branding
sudo mkdir -p /usr/share/matija-linux/docs

echo
echo "Kopiram release i branding datoteke..."
sudo cp "$PROJECT_DIR/config/matija-release" /usr/share/matija-linux/matija-release
sudo cp "$PROJECT_DIR/branding/branding.conf" /usr/share/matija-linux/branding/branding.conf

if [ -f "$PROJECT_DIR/docs/DESKTOP-README.txt" ]; then
  sudo cp "$PROJECT_DIR/docs/DESKTOP-README.txt" /usr/share/matija-linux/docs/DESKTOP-README.txt
fi

echo
echo "Kopiram README na desktop ako postoji..."
DESKTOP_DIR="$HOME/Desktop"

if [ ! -d "$DESKTOP_DIR" ] && [ -d "$HOME/Radna površina" ]; then
  DESKTOP_DIR="$HOME/Radna površina"
fi

if [ -d "$DESKTOP_DIR" ] && [ -f "$PROJECT_DIR/docs/DESKTOP-README.txt" ]; then
  cp "$PROJECT_DIR/docs/DESKTOP-README.txt" "$DESKTOP_DIR/Matija-Linux-README.txt"
  echo "README kopiran u: $DESKTOP_DIR"
else
  echo "Desktop direktorij nije pronađen ili README ne postoji."
fi

echo
echo "Provjera:"
ls -R /usr/share/matija-linux

echo
echo "Branding primijenjen."
echo "Wallpaper i logo će se dodati kad napravimo finalne datoteke."
