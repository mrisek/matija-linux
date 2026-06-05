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
echo "Branding primijenjen djelomično."
echo "Wallpaper/logo ćemo dodati kasnije."
