#!/usr/bin/env bash
set -e

echo "== Matija Linux Cleanup =="

echo "Ažuriram popis paketa..."
sudo apt update

echo "Čistim nepotrebne pakete..."
sudo apt autoremove --purge -y

echo "Čistim apt cache..."
sudo apt clean

echo "Čistim korisnički cache..."
rm -rf ~/.cache/thumbnails/* 2>/dev/null || true

echo "Provjera zauzeća diska:"
df -h /

echo "Gotovo."
