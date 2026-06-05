#!/usr/bin/env bash

echo "Provjeravam je li apt/dpkg slobodan..."

while sudo fuser /var/lib/dpkg/lock-frontend >/dev/null 2>&1 \
   || sudo fuser /var/lib/dpkg/lock >/dev/null 2>&1 \
   || sudo fuser /var/cache/apt/archives/lock >/dev/null 2>&1; do
  echo "apt/dpkg je zauzet. Čekam 5 sekundi..."
  sleep 5
done

echo "apt/dpkg je slobodan."
