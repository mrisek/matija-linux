#!/usr/bin/env bash
set -e

echo "== Matija Linux: old laptop tweaks =="
PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
"$PROJECT_DIR/scripts/wait-for-apt.sh"

echo "Instaliram zram..."
sudo apt update
sudo apt install -y zram-tools

echo "Postavljam swappiness na 10..."
echo 'vm.swappiness=10' | sudo tee /etc/sysctl.d/99-matija-swappiness.conf
sudo sysctl -p /etc/sysctl.d/99-matija-swappiness.conf

echo "Gasim NetworkManager wait-online..."
sudo systemctl disable NetworkManager-wait-online.service 2>/dev/null || true
sudo systemctl mask NetworkManager-wait-online.service 2>/dev/null || true

echo "Smanjujem GRUB timeout na 2 sekunde..."
sudo sed -i 's/^GRUB_TIMEOUT=.*/GRUB_TIMEOUT=2/' /etc/default/grub
sudo update-grub

echo "Čistim apt cache..."
sudo apt autoremove --purge -y
sudo apt clean

echo "Gotovo. Restart preporučen."
