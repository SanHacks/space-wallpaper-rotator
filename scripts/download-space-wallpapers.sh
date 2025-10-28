#!/bin/bash

CONFIG_FILE="$HOME/.config/wallpaper-rotator/config"
if [ -f "$CONFIG_FILE" ]; then
    source "$CONFIG_FILE"
else
    WALLPAPER_DIR="$HOME/Pictures/space-wallpapers"
fi

NUM_IMAGES="${1:-20}"

echo "🌌 Downloading $NUM_IMAGES space wallpapers from NASA APOD"
echo ""

mkdir -p "$WALLPAPER_DIR"

if ! command -v curl &> /dev/null; then
    echo "❌ curl not installed"
    echo "   Install: sudo apt install curl"
    exit 1
fi

echo "Fetching NASA APOD (going back randomly for variety)..."
echo ""

downloaded=0
attempts=0
max_attempts=$((NUM_IMAGES * 5))

# Go back up to 5 years for variety
MAX_DAYS_BACK=1825

while [ "$downloaded" -lt "$NUM_IMAGES" ] && [ "$attempts" -lt "$max_attempts" ]; do
    # Random day within the last 5 years
    random_days=$((RANDOM % MAX_DAYS_BACK))
    date_str=$(date -d "$(date +%Y%m%d) - $random_days days" +%Y%m%d 2>/dev/null || date -v-${random_days}d +%Y%m%d 2>/dev/null)
    
    output_file="$WALLPAPER_DIR/apod_${date_str}.jpg"
    
    if [ -f "$output_file" ]; then
        ((attempts++))
        continue
    fi
    
    page_url="https://apod.nasa.gov/apod/ap${date_str:2}.html"
    html=$(curl -s "$page_url" 2>/dev/null || true)
    
    image_url=$(echo "$html" | grep -oP 'href="image/[^"]+\.(jpg|jpeg|png)"' | head -1 | sed 's/href="//;s/"$//')
    [ -z "$image_url" ] && image_url=$(echo "$html" | grep -oP 'a href="image/[^"]+\.(jpg|jpeg|png)"' | head -1 | cut -d'"' -f2)
    
    if [ -n "$image_url" ]; then
        echo "📥 Downloading from $date_str..."
        curl -s -o "$output_file" "https://apod.nasa.gov/apod/$image_url" 2>/dev/null || true
        
        if [ -f "$output_file" ] && [ $(stat -c%s "$output_file") -gt 10000 ]; then
            echo "✅ $(basename "$output_file")"
            ((downloaded++))
        else
            rm -f "$output_file" 2>/dev/null || true
        fi
    fi
    
    ((attempts++))
    sleep 0.5
done

echo ""
echo "✨ Complete!"
TOTAL=$(find "$WALLPAPER_DIR" -type f \( -name "*.jpg" -o -name "*.png" -o -name "*.jpeg" \) 2>/dev/null | wc -l)
echo "📊 Total: $TOTAL wallpapers in $WALLPAPER_DIR"
echo ""

