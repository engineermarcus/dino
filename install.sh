#!/data/data/com.termux/files/usr/bin/env bash
# dino installer for Termux
# Usage: curl -fsSL https://raw.githubusercontent.com/<you>/dino/main/install.sh | bash

set -euo pipefail

REPO_RAW="https://raw.githubusercontent.com/engineermarcus/dino/main"
BIN_DIR="$PREFIX/bin"

echo "dino installer"
echo "==============="

if [ -z "${PREFIX:-}" ] || [[ "$PREFIX" != *"com.termux"* ]]; then
    echo "Warning: this doesn't look like a Termux environment."
    echo "dino is built for Termux + Termux:API. Continuing anyway..."
fi

echo "-> Updating package list..."
pkg update -y >/dev/null 2>&1 || true

echo "-> Installing termux-api, ffmpeg, python..."
pkg install -y termux-api ffmpeg python >/dev/null

echo "-> Installing yt-dlp (via pip)..."
pip install --upgrade pip >/dev/null 2>&1 || true
pip install --upgrade yt-dlp

echo "-> Downloading dino script..."
curl -fsSL "$REPO_RAW/dino" -o "$BIN_DIR/dino"
chmod +x "$BIN_DIR/dino"

echo "-> Setting up shared storage access (for ~/storage/downloads)..."
if [ ! -d "$HOME/storage" ]; then
    termux-setup-storage || echo "   (skipped — grant storage permission manually if prompted)"
    sleep 1
fi

mkdir -p "$HOME/storage/downloads/dino" 2>/dev/null || true

echo ""
echo "✅ dino installed to $BIN_DIR/dino"
echo ""
echo "IMPORTANT: install the 'Termux:API' app from F-Droid or Google Play"
echo "so clipboard access works, then grant it permission if prompted."
echo ""
echo "Try it now:"
echo "  1. Copy a TikTok/Instagram/Facebook/Twitter link"
echo "  2. Run: dino"
echo ""
echo "Other usage:"
echo "  dino --watch              # auto-download as you copy new links"
echo "  dino --dir ~/Downloads    # choose output folder"
echo "  dino <url> <url> ...      # download specific link(s) directly"

