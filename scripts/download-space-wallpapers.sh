#!/bin/bash

set -e

CONFIG_FILE="$HOME/.config/wallpaper-rotator/config"
if [ -f "$CONFIG_FILE" ]; then
    source "$CONFIG_FILE"
else
    WALLPAPER_DIR="$HOME/Pictures/space-wallpapers"
fi

NUM_IMAGES="${1:-10}"

echo "🌌 Downloading $NUM_IMAGES space wallpapers to $WALLPAPER_DIR"
echo ""

mkdir -p "$WALLPAPER_DIR"

if ! command -v curl &> /dev/null; then
    echo "❌ Error: curl is not installed"
    echo "   Install: sudo apt install curl"
    exit 1
fi
download_apod() {
    local date="$1"
    local output_file="$WALLPAPER_DIR/apod_${date}.jpg"
    
    [ -f "$output_file" ] && { echo "⏭️  Skipping $date"; return; }
    
    echo "📥 Downloading $date..."
    
    local page_url="https://apod.nasa.gov/apod/ap${date:2}.html"
    local html=$(curl -s "$page_url")
    local image_url=$(echo "$html" | grep -oP 'href="image/[^"]+\.(jpg|jpeg|png)"' | head -1 | sed 's/href="//;s/"$//')
    
    [ -z "$image_url" ] && image_url=$(echo "$html" | grep -oP 'a href="image/[^"]+\.(jpg|jpeg|png)"' | head -1 | cut -d'"' -f2)
    
    if [ -n "$image_url" ]; then
        curl -s -o "$output_file" "https://apod.nasa.gov/apod/$image_url"
        
        if [ -f "$output_file" ] && [ $(stat -c%s "$output_file") -gt 10000 ]; then
            echo "✅ $(basename "$output_file")"
        else
            rm -f "$output_file"
            echo "❌ Failed: $date"
        fi
    else
        echo "⚠️  No image: $date"
    fi
    
    sleep 1
}

echo "Fetching NASA APOD images..."
echo ""

current_date=$(date +%Y%m%d)
for i in $(seq 0 $((NUM_IMAGES * 2))); do
    date_str=$(date -d "$current_date - $i days" +%Y%m%d 2>/dev/null || date -v-${i}d +%Y%m%d 2>/dev/null)
    
    [ -n "$date_str" ] && download_apod "$date_str"
    
    downloaded=$(find "$WALLPAPER_DIR" -type f \( -name "*.jpg" -o -name "*.png" -o -name "*.jpeg" \) 2>/dev/null | wc -l)
    [ "$downloaded" -ge "$NUM_IMAGES" ] && break
done

echo ""
echo "✨ Complete!"
TOTAL=$(find "$WALLPAPER_DIR" -type f \( -name "*.jpg" -o -name "*.png" -o -name "*.jpeg" \) 2>/dev/null | wc -l)
echo "📊 Total: $TOTAL wallpapers in $WALLPAPER_DIR"
echo ""

