#!/bin/bash

# Space Wallpaper Rotator
# Automatically changes desktop wallpaper from a directory

# Load configuration file
CONFIG_FILE="$HOME/.config/wallpaper-rotator/config"
if [ -f "$CONFIG_FILE" ]; then
    source "$CONFIG_FILE"
else
    # Default configuration
    WALLPAPER_DIR="$HOME/Pictures/space-wallpapers"
    LOG_FILE="$HOME/.cache/wallpaper-rotator.log"
    ENABLE_LOGGING=true
fi

# Create log directory if it doesn't exist
mkdir -p "$(dirname "$LOG_FILE")"

# Function to log messages
log_message() {
    if [ "$ENABLE_LOGGING" = true ]; then
        echo "[$(date '+%Y-%m-%d %H:%M:%S')] $1" >> "$LOG_FILE"
    fi
}

# Check if wallpaper directory exists
if [ ! -d "$WALLPAPER_DIR" ]; then
    log_message "ERROR: Wallpaper directory does not exist: $WALLPAPER_DIR"
    exit 1
fi

# Get list of image files
mapfile -t WALLPAPERS < <(find "$WALLPAPER_DIR" -type f \( -iname "*.jpg" -o -iname "*.jpeg" -o -iname "*.png" -o -iname "*.webp" \) 2>/dev/null)

# Check if we have any wallpapers
if [ ${#WALLPAPERS[@]} -eq 0 ]; then
    log_message "WARNING: No wallpapers found in $WALLPAPER_DIR"
    exit 1
fi

# Select a random wallpaper
RANDOM_WALLPAPER="${WALLPAPERS[$RANDOM % ${#WALLPAPERS[@]}]}"

log_message "Changing wallpaper to: $(basename "$RANDOM_WALLPAPER")"

# Detect desktop environment and set wallpaper accordingly
if [ -n "$GNOME_DESKTOP_SESSION_ID" ] || [ "$XDG_CURRENT_DESKTOP" = "GNOME" ] || [ "$XDG_CURRENT_DESKTOP" = "ubuntu:GNOME" ]; then
    # GNOME
    gsettings set org.gnome.desktop.background picture-uri "file://$RANDOM_WALLPAPER"
    gsettings set org.gnome.desktop.background picture-uri-dark "file://$RANDOM_WALLPAPER"
    log_message "Set wallpaper using GNOME gsettings"
    
elif [ "$XDG_CURRENT_DESKTOP" = "KDE" ] || [ "$XDG_CURRENT_DESKTOP" = "plasma" ]; then
    # KDE Plasma
    qdbus org.kde.plasmashell /PlasmaShell org.kde.PlasmaShell.evaluateScript "
        var allDesktops = desktops();
        for (i=0; i<allDesktops.length; i++) {
            d = allDesktops[i];
            d.wallpaperPlugin = 'org.kde.image';
            d.currentConfigGroup = Array('Wallpaper', 'org.kde.image', 'General');
            d.writeConfig('Image', 'file://$RANDOM_WALLPAPER');
        }
    "
    log_message "Set wallpaper using KDE Plasma"
    
elif [ "$XDG_CURRENT_DESKTOP" = "XFCE" ]; then
    # XFCE
    xfconf-query -c xfce4-desktop -p /backdrop/screen0/monitor0/workspace0/last-image -s "$RANDOM_WALLPAPER"
    log_message "Set wallpaper using XFCE"
    
elif [ "$XDG_CURRENT_DESKTOP" = "MATE" ]; then
    # MATE
    gsettings set org.mate.background picture-filename "$RANDOM_WALLPAPER"
    log_message "Set wallpaper using MATE"
    
elif [ "$XDG_CURRENT_DESKTOP" = "Cinnamon" ]; then
    # Cinnamon
    gsettings set org.cinnamon.desktop.background picture-uri "file://$RANDOM_WALLPAPER"
    log_message "Set wallpaper using Cinnamon"
    
else
    # Fallback: try feh (works for most window managers)
    if command -v feh &> /dev/null; then
        feh --bg-scale "$RANDOM_WALLPAPER"
        log_message "Set wallpaper using feh"
    else
        log_message "ERROR: Could not detect desktop environment or feh not installed"
        exit 1
    fi
fi

log_message "Wallpaper rotation complete"

