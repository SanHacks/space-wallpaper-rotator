#!/bin/bash

set -e

GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
CYAN='\033[0;36m'
NC='\033[0m'

CONFIG_FILE="$HOME/.config/wallpaper-rotator/config"
SYSTEMD_TIMER="$HOME/.config/systemd/user/wallpaper-rotator.timer"

echo ""
echo -e "${CYAN}🌌 Wallpaper Rotator Configuration${NC}"
echo "=============================================="
echo ""

mkdir -p "$(dirname "$CONFIG_FILE")"
if [ -f "$CONFIG_FILE" ]; then
    source "$CONFIG_FILE"
else
    WALLPAPER_DIR="$HOME/Pictures/space-wallpapers"
    ROTATION_INTERVAL=1
    LOG_FILE="$HOME/.cache/wallpaper-rotator.log"
    ENABLE_LOGGING=true
fi

echo "Current:"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo -e "${BLUE}Directory:${NC} $WALLPAPER_DIR"
echo -e "${BLUE}Interval:${NC}  $ROTATION_INTERVAL minute(s)"
echo -e "${BLUE}Logging:${NC}   $ENABLE_LOGGING"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""

read -p "Change configuration? (y/n) " -n 1 -r
echo ""
[[ ! $REPLY =~ ^[Yy]$ ]] && exit 0

echo ""
echo -e "${YELLOW}⏱️  Rotation Interval${NC}"
echo "1=1min, 5=5min, 15=15min, 30=30min, 60=1hour"
read -p "Minutes [$ROTATION_INTERVAL]: " NEW_INTERVAL
ROTATION_INTERVAL=${NEW_INTERVAL:-$ROTATION_INTERVAL}
echo ""

echo -e "${YELLOW}📁 Wallpaper Directory${NC}"
read -p "Path [$WALLPAPER_DIR]: " NEW_DIR
WALLPAPER_DIR=${NEW_DIR:-$WALLPAPER_DIR}
WALLPAPER_DIR="${WALLPAPER_DIR/#\~/$HOME}"

if [ ! -d "$WALLPAPER_DIR" ]; then
    read -p "Create directory? (y/n) " -n 1 -r
    echo ""
    [[ $REPLY =~ ^[Yy]$ ]] && mkdir -p "$WALLPAPER_DIR" && echo -e "${GREEN}✅ Created${NC}"
fi
echo ""

echo -e "${YELLOW}📝 Logging${NC}"
read -p "Enable? (y/n) [$([[ $ENABLE_LOGGING == true ]] && echo 'y' || echo 'n')]: " -n 1 -r
echo ""
ENABLE_LOGGING=false
[[ $REPLY =~ ^[Yy]$ ]] || [[ -z $REPLY && $ENABLE_LOGGING == true ]] && ENABLE_LOGGING=true
echo ""

cat > "$CONFIG_FILE" << EOF
WALLPAPER_DIR="$WALLPAPER_DIR"
ROTATION_INTERVAL=$ROTATION_INTERVAL
LOG_FILE="$LOG_FILE"
ENABLE_LOGGING=$ENABLE_LOGGING
EOF

echo -e "${GREEN}✅ Saved to $CONFIG_FILE${NC}"
echo ""
if [ -f "$SYSTEMD_TIMER" ]; then
    sed "s/OnUnitActiveSec=.*/OnUnitActiveSec=${ROTATION_INTERVAL}m/" "$SYSTEMD_TIMER" > "${SYSTEMD_TIMER}.tmp"
    mv "${SYSTEMD_TIMER}.tmp" "$SYSTEMD_TIMER"
    systemctl --user daemon-reload
    systemctl --user restart wallpaper-rotator.timer
    echo -e "${GREEN}✅ Timer restarted${NC}"
else
    echo -e "${YELLOW}⚠️  Timer not found. Run install.sh${NC}"
fi

echo ""
echo -e "${GREEN}✨ Complete!${NC}"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo -e "${BLUE}Interval:${NC} $ROTATION_INTERVAL min"
echo -e "${BLUE}Directory:${NC} $WALLPAPER_DIR"
echo -e "${BLUE}Logging:${NC} $ENABLE_LOGGING"
echo ""

WALLPAPER_COUNT=$(find "$WALLPAPER_DIR" -type f \( -iname "*.jpg" -o -iname "*.jpeg" -o -iname "*.png" -o -iname "*.webp" \) 2>/dev/null | wc -l || echo 0)

if [ "$WALLPAPER_COUNT" -eq 0 ]; then
    echo -e "${YELLOW}⚠️  No wallpapers found${NC}"
    read -p "Download NASA wallpapers? (y/n) " -n 1 -r
    echo ""
    if [[ $REPLY =~ ^[Yy]$ ]]; then
        command -v download-space-wallpapers.sh &> /dev/null && download-space-wallpapers.sh || \
        [ -f "$HOME/.local/bin/download-space-wallpapers.sh" ] && "$HOME/.local/bin/download-space-wallpapers.sh" || \
        echo "Script not found. Run install.sh"
    fi
else
    echo -e "${GREEN}✅ $WALLPAPER_COUNT wallpaper(s)${NC}"
fi
echo ""

