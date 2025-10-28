#!/bin/bash

set -e

CONFIG_FILE="$HOME/.config/wallpaper-rotator/config"
if [ -f "$CONFIG_FILE" ]; then
    source "$CONFIG_FILE"
else
    WALLPAPER_DIR="$HOME/Pictures/space-wallpapers"
    LOG_FILE="$HOME/.cache/wallpaper-rotator.log"
    ENABLE_LOGGING=true
fi

mkdir -p "$(dirname "$LOG_FILE")"

log_message() {
    [ "$ENABLE_LOGGING" = true ] && echo "[$(date '+%Y-%m-%d %H:%M:%S')] $1" >> "$LOG_FILE"
}

[ ! -d "$WALLPAPER_DIR" ] && { log_message "ERROR: Directory not found: $WALLPAPER_DIR"; exit 1; }

mapfile -t WALLPAPERS < <(find "$WALLPAPER_DIR" -type f \( -iname "*.jpg" -o -iname "*.jpeg" -o -iname "*.png" -o -iname "*.webp" \) 2>/dev/null)

[ ${#WALLPAPERS[@]} -eq 0 ] && { log_message "WARNING: No wallpapers found"; exit 1; }

RANDOM_WALLPAPER="${WALLPAPERS[$RANDOM % ${#WALLPAPERS[@]}]}"

log_message "Changing to: $(basename "$RANDOM_WALLPAPER")"
if [ -n "$GNOME_DESKTOP_SESSION_ID" ] || [[ "$XDG_CURRENT_DESKTOP" == *"GNOME"* ]]; then
    gsettings set org.gnome.desktop.background picture-uri "file://$RANDOM_WALLPAPER"
    gsettings set org.gnome.desktop.background picture-uri-dark "file://$RANDOM_WALLPAPER"
    log_message "GNOME"
elif [[ "$XDG_CURRENT_DESKTOP" == *"KDE"* ]] || [[ "$XDG_CURRENT_DESKTOP" == *"plasma"* ]]; then
    qdbus org.kde.plasmashell /PlasmaShell org.kde.PlasmaShell.evaluateScript "
        var allDesktops = desktops();
        for (i=0; i<allDesktops.length; i++) {
            d = allDesktops[i];
            d.wallpaperPlugin = 'org.kde.image';
            d.currentConfigGroup = Array('Wallpaper', 'org.kde.image', 'General');
            d.writeConfig('Image', 'file://$RANDOM_WALLPAPER');
        }
    "
    log_message "KDE"
elif [ "$XDG_CURRENT_DESKTOP" = "XFCE" ]; then
    xfconf-query -c xfce4-desktop -p /backdrop/screen0/monitor0/workspace0/last-image -s "$RANDOM_WALLPAPER"
    log_message "XFCE"
elif [ "$XDG_CURRENT_DESKTOP" = "MATE" ]; then
    gsettings set org.mate.background picture-filename "$RANDOM_WALLPAPER"
    log_message "MATE"
elif [ "$XDG_CURRENT_DESKTOP" = "Cinnamon" ]; then
    gsettings set org.cinnamon.desktop.background picture-uri "file://$RANDOM_WALLPAPER"
    log_message "Cinnamon"
elif command -v feh &> /dev/null; then
    feh --bg-scale "$RANDOM_WALLPAPER"
    log_message "feh"
else
    log_message "ERROR: Unsupported DE"
    exit 1
fi

