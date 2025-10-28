#!/bin/bash

# Space Wallpaper Rotator - Installer
# This script installs the wallpaper rotation system

set -e  # Exit on error

echo "🌌 Space Wallpaper Rotator - Installer"
echo "========================================"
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
CONFIG_DIR="$HOME/.config/wallpaper-rotator"

# Check if running as root
if [ "$EUID" -eq 0 ]; then
    echo -e "${RED}❌ Error: Do not run this script as root or with sudo${NC}"
    echo "   This installer sets up user-level systemd services."
    exit 1
fi

# Check for required commands
echo "🔍 Checking prerequisites..."
MISSING_DEPS=()

if ! command -v curl &> /dev/null; then
    MISSING_DEPS+=("curl")
fi

if [ ${#MISSING_DEPS[@]} -gt 0 ]; then
    echo -e "${RED}❌ Missing required packages: ${MISSING_DEPS[*]}${NC}"
    echo ""
    echo "Please install them first:"
    echo "  Ubuntu/Debian: sudo apt install ${MISSING_DEPS[*]}"
    echo "  Fedora:        sudo dnf install ${MISSING_DEPS[*]}"
    echo "  Arch:          sudo pacman -S ${MISSING_DEPS[*]}"
    exit 1
fi

echo -e "${GREEN}✅ All prerequisites satisfied${NC}"
echo ""

# Create directories
echo "📁 Creating directories..."
mkdir -p "$INSTALL_DIR"
mkdir -p "$SYSTEMD_DIR"
mkdir -p "$WALLPAPER_DIR"
mkdir -p "$CONFIG_DIR"
echo -e "${GREEN}✅ Directories created${NC}"
echo ""

# Install scripts
echo "📝 Installing scripts..."
cp scripts/rotate-wallpaper.sh "$INSTALL_DIR/"
cp scripts/download-space-wallpapers.sh "$INSTALL_DIR/"
cp scripts/configure.sh "$INSTALL_DIR/"
chmod +x "$INSTALL_DIR/rotate-wallpaper.sh"
chmod +x "$INSTALL_DIR/download-space-wallpapers.sh"
chmod +x "$INSTALL_DIR/configure.sh"
echo -e "${GREEN}✅ Scripts installed to $INSTALL_DIR${NC}"
echo ""

# Create default configuration
echo "⚙️  Creating configuration file..."
if [ ! -f "$CONFIG_DIR/config" ]; then
    cat > "$CONFIG_DIR/config" << EOF
# Space Wallpaper Rotator Configuration
# Created on $(date)

WALLPAPER_DIR="$WALLPAPER_DIR"
ROTATION_INTERVAL=1
LOG_FILE="$HOME/.cache/wallpaper-rotator.log"
ENABLE_LOGGING=true
EOF
    echo -e "${GREEN}✅ Configuration file created${NC}"
else
    echo -e "${YELLOW}ℹ️  Configuration file already exists, keeping existing settings${NC}"
fi
echo ""

# Install systemd units
echo "⚙️  Installing systemd units..."
cp systemd/wallpaper-rotator.service "$SYSTEMD_DIR/"
cp systemd/wallpaper-rotator.timer "$SYSTEMD_DIR/"
echo -e "${GREEN}✅ Systemd units installed${NC}"
echo ""

# Reload systemd
echo "🔄 Reloading systemd..."
systemctl --user daemon-reload
echo -e "${GREEN}✅ Systemd reloaded${NC}"
echo ""

# Enable and start timer
echo "🚀 Enabling and starting wallpaper rotation timer..."
systemctl --user enable wallpaper-rotator.timer
systemctl --user start wallpaper-rotator.timer
echo -e "${GREEN}✅ Timer enabled and started${NC}"
echo ""

# Check if wallpapers exist
WALLPAPER_COUNT=$(find "$WALLPAPER_DIR" -type f \( -iname "*.jpg" -o -iname "*.jpeg" -o -iname "*.png" -o -iname "*.webp" \) 2>/dev/null | wc -l)

if [ "$WALLPAPER_COUNT" -eq 0 ]; then
    echo -e "${YELLOW}⚠️  No wallpapers found in $WALLPAPER_DIR${NC}"
    echo ""
    read -p "Would you like to download some NASA APOD wallpapers now? (y/n) " -n 1 -r
    echo ""
    if [[ $REPLY =~ ^[Yy]$ ]]; then
        echo ""
        echo "📥 Downloading wallpapers..."
        "$INSTALL_DIR/download-space-wallpapers.sh"
        echo ""
        # Set first wallpaper immediately
        echo "🖼️  Setting initial wallpaper..."
        "$INSTALL_DIR/rotate-wallpaper.sh"
    else
        echo ""
        echo -e "${YELLOW}⚠️  Remember to add wallpapers to $WALLPAPER_DIR${NC}"
        echo "   Or run: download-space-wallpapers.sh"
    fi
else
    echo -e "${GREEN}✅ Found $WALLPAPER_COUNT wallpaper(s) in $WALLPAPER_DIR${NC}"
    echo ""
    echo "🖼️  Setting initial wallpaper..."
    "$INSTALL_DIR/rotate-wallpaper.sh"
fi

echo ""
echo "================================================"
echo -e "${GREEN}✨ Installation Complete!${NC}"
echo "================================================"
echo ""
echo "Your wallpaper will now rotate automatically every minute!"
echo ""
echo "📋 Quick Commands:"
echo "  • Configure settings:    configure.sh"
echo "  • Change wallpaper now:  rotate-wallpaper.sh"
echo "  • Download wallpapers:   download-space-wallpapers.sh"
echo "  • Check status:          systemctl --user status wallpaper-rotator.timer"
echo "  • View logs:             tail -f ~/.cache/wallpaper-rotator.log"
echo ""
echo "⚙️  Easy Configuration:"
echo "   Run: configure.sh"
echo "   Change rotation interval, wallpaper directory, and more!"
echo ""
echo "📁 Configuration: $CONFIG_DIR/config"
echo "📁 Wallpapers: $WALLPAPER_DIR"
echo ""
echo "🚀 Enjoy your cosmic desktop!"
echo ""

