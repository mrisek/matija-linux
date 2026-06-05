#!/usr/bin/env bash

echo "=================================="
echo " Matija Linux Health Check"
echo "=================================="
echo

echo "== Sustav =="
lsb_release -a 2>/dev/null || cat /etc/os-release
echo

echo "== Kernel =="
uname -r
echo

echo "== Boot time =="
systemd-analyze
echo

echo "== RAM =="
free -h
echo

echo "== Swap =="
swapon --show
echo

echo "== Diskovi =="
lsblk -o NAME,SIZE,ROTA,TYPE,FSTYPE,MOUNTPOINTS,MODEL
echo

echo "== Filesystem usage =="
df -h /
echo

echo "== Najsporiji servisi =="
systemd-analyze blame | head -15
echo

echo "== SMART status =="
if command -v smartctl >/dev/null 2>&1; then
  for disk in /dev/sd?; do
    [ -e "$disk" ] || continue
    echo "--- $disk ---"
    sudo smartctl -H "$disk" 2>/dev/null || true
  done
else
  echo "smartmontools nije instaliran."
fi

echo
echo "Health check završen."
