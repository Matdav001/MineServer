#!/bin/bash
set -e

PLUGIN_DIR="/data/plugins"
mkdir -p "$PLUGIN_DIR"

echo "[init] Downloading SkinsRestorer..."

URL=$(curl -s https://api.github.com/repos/SkinsRestorer/SkinsRestorer/releases/latest \
  | grep browser_download_url \
  | grep 'SkinsRestorer\.jar"' \
  | head -n 1 \
  | cut -d '"' -f 4)

if [ -z "$URL" ]; then
  echo "[ERROR] Failed to get download URL!"
  exit 1
fi

echo "[init] Download URL: $URL"

curl -L "$URL" -o "$PLUGIN_DIR/SkinsRestorer.jar"

echo "[init] Starting Minecraft server..."

exec /start
