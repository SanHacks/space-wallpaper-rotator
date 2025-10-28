#!/bin/bash

# Space Wallpaper Rotator - Configuration Tool
# Easy interactive configuration

set -e

# Colors
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
CYAN='\033[0;36m'
NC='\033[0m' # No Color

CONFIG_FILE="$HOME/.config/wallpaper-rotator/config"
SYSTEMD_TIMER="$HOME/.config/systemd/user/wallpaper-rotator.timer"

echo ""
echo -e "${CYAN}🌌 Space Wallpaper Rotator - Configuration${NC}"
echo "=============================================="
echo ""

# Create config directory if it doesn't exist
mkdir -p "$(dirname "$CONFIG_FILE")"

# Load existing config or set defaults
if [ -f "$CONFIG_FILE" ]; then
    source "$CONFIG_FILE"
else
    WALLPAPER_DIR="$HOME/Pictures/space-wallpapers"
    ROTATION_INTERVAL=1
    LOG_FILE="$HOME/.cache/wallpaper-rotator.log"
    ENABLE_LOGGING=true
fi

echo "Current Configuration:"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo -e "${BLUE}Wallpaper Directory:${NC} $WALLPAPER_DIR"
echo -e "${BLUE}Rotation Interval:${NC}   $ROTATION_INTERVAL minute(s)"
echo -e "${BLUE}Logging Enabled:${NC}     $ENABLE_LOGGING"
echo -e "${BLUE}Log File:${NC}            $LOG_FILE"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""

# Ask if user wants to change settings
read -p "Do you want to change the configuration? (y/n) " -n 1 -r
echo ""
if [[ ! $REPLY =~ ^[Yy]$ ]]; then
    echo "Configuration unchanged."
    exit 0
fi

echo ""
echo "Let's configure your wallpaper rotator!"
echo ""

# Rotation interval
echo -e "${YELLOW}⏱️  Rotation Interval${NC}"
echo "How often should the wallpaper change?"
echo "  1 = Every minute (recommended for variety)"
echo "  5 = Every 5 minutes"
echo "  15 = Every 15 minutes"
echo "  30 = Every 30 minutes"
echo "  60 = Every hour"
read -p "Enter interval in minutes [$ROTATION_INTERVAL]: " NEW_INTERVAL
ROTATION_INTERVAL=${NEW_INTERVAL:-$ROTATION_INTERVAL}
echo ""

# Wallpaper directory
echo -e "${YELLOW}📁 Wallpaper Directory${NC}"
read -p "Enter wallpaper directory [$WALLPAPER_DIR]: " NEW_DIR
WALLPAPER_DIR=${NEW_DIR:-$WALLPAPER_DIR}
# Expand tilde
WALLPAPER_DIR="${WALLPAPER_DIR/#\~/$HOME}"

# Create directory if it doesn't exist
if [ ! -d "$WALLPAPER_DIR" ]; then
    read -p "Directory doesn't exist. Create it? (y/n) " -n 1 -r
    echo ""
    if [[ $REPLY =~ ^[Yy]$ ]]; then
        mkdir -p "$WALLPAPER_DIR"
        echo -e "${GREEN}✅ Directory created${NC}"
    fi
fi
echo ""

# Logging
echo -e "${YELLOW}📝 Logging${NC}"
read -p "Enable logging? (y/n) [$([[ $ENABLE_LOGGING == true ]] && echo 'y' || echo 'n')]: " -n 1 -r
echo ""
if [[ $REPLY =~ ^[Yy]$ ]] || [[ -z $REPLY && $ENABLE_LOGGING == true ]]; then
    ENABLE_LOGGING=true
else
    ENABLE_LOGGING=false
fi
echo ""

# Save configuration
echo "Saving configuration..."
cat > "$CONFIG_FILE" << EOF
# Space Wallpaper Rotator Configuration
# Auto-generated on $(date)

WALLPAPER_DIR="$WALLPAPER_DIR"
ROTATION_INTERVAL=$ROTATION_INTERVAL
LOG_FILE="$LOG_FILE"
ENABLE_LOGGING=$ENABLE_LOGGING
EOF

echo -e "${GREEN}✅ Configuration saved to $CONFIG_FILE${NC}"
echo ""

# Update systemd timer
if [ -f "$SYSTEMD_TIMER" ]; then
    echo "Updating systemd timer..."
    
    # Create temporary file with new interval
    sed "s/OnUnitActiveSec=.*/OnUnitActiveSec=${ROTATION_INTERVAL}m/" "$SYSTEMD_TIMER" > "${SYSTEMD_TIMER}.tmp"
    mv "${SYSTEMD_TIMER}.tmp" "$SYSTEMD_TIMER"
    
    # Reload and restart timer
    systemctl --user daemon-reload
    systemctl --user restart wallpaper-rotator.timer
    
    echo -e "${GREEN}✅ Timer updated and restarted${NC}"
else
    echo -e "${YELLOW}⚠️  Systemd timer not found. Run install.sh first.${NC}"
fi

echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo -e "${GREEN}✨ Configuration Complete!${NC}"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""
echo "New Settings:"
echo -e "  ${BLUE}Rotation Interval:${NC} Every $ROTATION_INTERVAL minute(s)"
echo -e "  ${BLUE}Wallpaper Directory:${NC} $WALLPAPER_DIR"
echo -e "  ${BLUE}Logging:${NC} $ENABLE_LOGGING"
echo ""
echo "Changes will take effect on the next rotation cycle."
echo ""

# Check wallpaper count
WALLPAPER_COUNT=$(find "$WALLPAPER_DIR" -type f \( -iname "*.jpg" -o -iname "*.jpeg" -o -iname "*.png" -o -iname "*.webp" \) 2>/dev/null | wc -l || echo 0)

if [ "$WALLPAPER_COUNT" -eq 0 ]; then
    echo -e "${YELLOW}⚠️  No wallpapers found in $WALLPAPER_DIR${NC}"
    echo ""
    read -p "Download some NASA wallpapers now? (y/n) " -n 1 -r
    echo ""
    if [[ $REPLY =~ ^[Yy]$ ]]; then
        if command -v download-space-wallpapers.sh &> /dev/null; then
            download-space-wallpapers.sh
        elif [ -f "$HOME/.local/bin/download-space-wallpapers.sh" ]; then
            "$HOME/.local/bin/download-space-wallpapers.sh"
        else
            echo "Download script not found. Please run install.sh first."
        fi
    fi
else
    echo -e "${GREEN}✅ Found $WALLPAPER_COUNT wallpaper(s)${NC}"
fi

echo ""
echo "Run 'rotate-wallpaper.sh' to change wallpaper immediately!"
echo ""

