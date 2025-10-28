#!/bin/bash

# Space Wallpaper Rotator - Uninstaller
# This script removes the wallpaper rotation system

set -e  # Exit on error

echo "🌌 Space Wallpaper Rotator - Uninstaller"
echo "========================================="
echo ""

# Colors for output
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m' # No Color

# Directories
INSTALL_DIR="$HOME/.local/bin"
SYSTEMD_DIR="$HOME/.config/systemd/user"
WALLPAPER_DIR="$HOME/Pictures/space-wallpapers"

# Check if running as root
if [ "$EUID" -eq 0 ]; then
    echo -e "${RED}❌ Error: Do not run this script as root or with sudo${NC}"
    exit 1
fi

# Stop and disable timer
echo "⏹️  Stopping and disabling wallpaper rotation timer..."
if systemctl --user is-active --quiet wallpaper-rotator.timer; then
    systemctl --user stop wallpaper-rotator.timer
    echo -e "${GREEN}✅ Timer stopped${NC}"
else
    echo "ℹ️  Timer is not running"
fi

if systemctl --user is-enabled --quiet wallpaper-rotator.timer 2>/dev/null; then
    systemctl --user disable wallpaper-rotator.timer
    echo -e "${GREEN}✅ Timer disabled${NC}"
else
    echo "ℹ️  Timer is not enabled"
fi
echo ""

# Remove systemd units
echo "🗑️  Removing systemd units..."
if [ -f "$SYSTEMD_DIR/wallpaper-rotator.service" ]; then
    rm "$SYSTEMD_DIR/wallpaper-rotator.service"
    echo -e "${GREEN}✅ Removed wallpaper-rotator.service${NC}"
fi

if [ -f "$SYSTEMD_DIR/wallpaper-rotator.timer" ]; then
    rm "$SYSTEMD_DIR/wallpaper-rotator.timer"
    echo -e "${GREEN}✅ Removed wallpaper-rotator.timer${NC}"
fi
echo ""

# Reload systemd
echo "🔄 Reloading systemd..."
systemctl --user daemon-reload
echo -e "${GREEN}✅ Systemd reloaded${NC}"
echo ""

# Remove scripts
echo "🗑️  Removing scripts..."
if [ -f "$INSTALL_DIR/rotate-wallpaper.sh" ]; then
    rm "$INSTALL_DIR/rotate-wallpaper.sh"
    echo -e "${GREEN}✅ Removed rotate-wallpaper.sh${NC}"
fi

if [ -f "$INSTALL_DIR/download-space-wallpapers.sh" ]; then
    rm "$INSTALL_DIR/download-space-wallpapers.sh"
    echo -e "${GREEN}✅ Removed download-space-wallpapers.sh${NC}"
fi
echo ""

# Ask about wallpapers
WALLPAPER_COUNT=$(find "$WALLPAPER_DIR" -type f \( -iname "*.jpg" -o -iname "*.jpeg" -o -iname "*.png" -o -iname "*.webp" \) 2>/dev/null | wc -l || echo 0)

if [ "$WALLPAPER_COUNT" -gt 0 ]; then
    echo -e "${YELLOW}📁 Found $WALLPAPER_COUNT wallpaper(s) in $WALLPAPER_DIR${NC}"
    echo ""
    read -p "Do you want to remove the wallpapers too? (y/n) " -n 1 -r
    echo ""
    if [[ $REPLY =~ ^[Yy]$ ]]; then
        rm -rf "$WALLPAPER_DIR"
        echo -e "${GREEN}✅ Wallpapers removed${NC}"
    else
        echo "ℹ️  Wallpapers kept in $WALLPAPER_DIR"
    fi
else
    if [ -d "$WALLPAPER_DIR" ]; then
        rmdir "$WALLPAPER_DIR" 2>/dev/null || true
    fi
fi
echo ""

# Remove log file
if [ -f "$HOME/.cache/wallpaper-rotator.log" ]; then
    rm "$HOME/.cache/wallpaper-rotator.log"
    echo -e "${GREEN}✅ Removed log file${NC}"
    echo ""
fi

echo "================================================"
echo -e "${GREEN}✨ Uninstallation Complete!${NC}"
echo "================================================"
echo ""
echo "The Space Wallpaper Rotator has been removed from your system."
echo ""
echo "To reinstall, run: ./install.sh"
echo ""

