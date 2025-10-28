#!/bin/bash

# Download Space Wallpapers from NASA APOD
# This script downloads recent Astronomy Picture of the Day images

WALLPAPER_DIR="$HOME/Pictures/space-wallpapers"
NUM_IMAGES=10  # Number of recent images to download

echo "🌌 Downloading space wallpapers to $WALLPAPER_DIR"
echo ""

# Create directory if it doesn't exist
mkdir -p "$WALLPAPER_DIR"

# Check if curl is installed
if ! command -v curl &> /dev/null; then
    echo "❌ Error: curl is not installed. Please install it first:"
    echo "   sudo apt install curl"
    exit 1
fi

# Function to download APOD image
download_apod() {
    local date="$1"
    local output_file="$WALLPAPER_DIR/apod_${date}.jpg"
    
    # Skip if already exists
    if [ -f "$output_file" ]; then
        echo "⏭️  Skipping $date (already exists)"
        return
    fi
    
    echo "📥 Downloading image from $date..."
    
    # Get the APOD page HTML
    local page_url="https://apod.nasa.gov/apod/ap${date:2}.html"
    local html=$(curl -s "$page_url")
    
    # Extract image URL (look for jpg, png, or jpeg in href/src)
    local image_url=$(echo "$html" | grep -oP 'href="image/[^"]+\.(jpg|jpeg|png)"' | head -1 | sed 's/href="//;s/"$//')
    
    if [ -z "$image_url" ]; then
        # Try alternative pattern
        image_url=$(echo "$html" | grep -oP 'a href="image/[^"]+\.(jpg|jpeg|png)"' | head -1 | cut -d'"' -f2)
    fi
    
    if [ -n "$image_url" ]; then
        local full_url="https://apod.nasa.gov/apod/$image_url"
        curl -s -o "$output_file" "$full_url"
        
        # Check if download was successful and file size is reasonable
        if [ -f "$output_file" ] && [ $(stat -c%s "$output_file") -gt 10000 ]; then
            echo "✅ Downloaded: $(basename "$output_file")"
        else
            rm -f "$output_file"
            echo "❌ Failed to download from $date"
        fi
    else
        echo "⚠️  No image found for $date (might be a video)"
    fi
    
    sleep 1  # Be nice to NASA servers
}

# Download recent APOD images
echo "Fetching recent Astronomy Picture of the Day images..."
echo ""

current_date=$(date +%Y%m%d)
for i in $(seq 0 $((NUM_IMAGES * 2))); do
    # Go back i days
    date_str=$(date -d "$current_date - $i days" +%Y%m%d 2>/dev/null || date -v-${i}d +%Y%m%d 2>/dev/null)
    
    if [ -n "$date_str" ]; then
        download_apod "$date_str"
        
        # Count downloaded files
        downloaded=$(find "$WALLPAPER_DIR" -type f \( -name "*.jpg" -o -name "*.png" -o -name "*.jpeg" \) 2>/dev/null | wc -l)
        if [ "$downloaded" -ge "$NUM_IMAGES" ]; then
            break
        fi
    fi
done

echo ""
echo "✨ Download complete!"
echo ""
echo "📊 Total wallpapers: $(find "$WALLPAPER_DIR" -type f \( -name "*.jpg" -o -name "*.png" -o -name "*.jpeg" \) 2>/dev/null | wc -l)"
echo "📁 Location: $WALLPAPER_DIR"
echo ""
echo "💡 To add more wallpapers manually, download from:"
echo "   • NASA: https://images.nasa.gov/"
echo "   • ESA Hubble: https://esahubble.org/images/"
echo "   • Unsplash: https://unsplash.com/s/photos/space-wallpaper"
echo ""

