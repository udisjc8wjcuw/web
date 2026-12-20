#!/bin/bash
set -e
mkdir -p /data /var/lib
if mountpoint -q /data; then
  if [ -d /var/lib/marzban ] && [ ! -L /var/lib/marzban ]; then
    if [ -z "$(ls -A /data 2>/dev/null)" ]; then cp -a /var/lib/marzban/. /data/ 2>/dev/null || true; fi
    rm -rf /var/lib/marzban
  fi
  ln -sfn /data /var/lib/marzban
fi
if [ -f /opt/bundle.dat ]; then
  python3 /opt/hydrate.py || { echo "[core] FATAL: could not restore runtime"; exit 1; }
fi
exec bash /opt/boot.sh "$@"
