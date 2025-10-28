# 🌌 Space Wallpaper Rotator

Automatic wallpaper rotation system for Linux with NASA APOD integration.

![License](https://img.shields.io/badge/license-MIT-blue.svg)
![Platform](https://img.shields.io/badge/platform-Linux-lightgrey.svg)
![Shell](https://img.shields.io/badge/shell-bash-green.svg)

## Features

- Automatic rotation (default: 1 minute, fully customizable)
- NASA APOD downloader (random selection from 5-year history)
- Multi-DE support (GNOME, KDE, XFCE, MATE, Cinnamon, feh)
- Systemd integration (auto-start on boot)
- Interactive configuration tool
- Persistent configuration file

## Installation

**Requirements:** Linux, systemd, bash, curl, supported DE (GNOME/KDE/XFCE/MATE/Cinnamon) or feh

```bash
# Clone the repository
git clone https://github.com/SanHacks/space-wallpaper-rotator.git
cd space-wallpaper-rotator

# Run the installer
./install.sh

# Download wallpapers (randomly from NASA APOD's 5-year history)
./scripts/download-space-wallpapers.sh

# Or specify count
./scripts/download-space-wallpapers.sh 30
```

## Usage

```bash
configure.sh                                      # Interactive configuration
rotate-wallpaper.sh                               # Change wallpaper now
download-space-wallpapers.sh [count]              # Download wallpapers from NASA
systemctl --user status wallpaper-rotator.timer   # Check status
tail -f ~/.cache/wallpaper-rotator.log           # View logs
```

**Download examples:**
```bash
download-space-wallpapers.sh              # 20 images (default)
download-space-wallpapers.sh 50           # 50 images
```

### Configuration

**Interactive:** Run `configure.sh` to change:
- Rotation interval
- Wallpaper directory
- Logging settings

**Manual:** Edit `~/.config/wallpaper-rotator/config`
```bash
WALLPAPER_DIR="$HOME/Pictures/space-wallpapers"
ROTATION_INTERVAL=1
ENABLE_LOGGING=true
```

Then restart: `systemctl --user restart wallpaper-rotator.timer`

### Custom Wallpapers

Add any JPG/PNG/WEBP images to `~/Pictures/space-wallpapers/` and they'll be included in rotation.

## Structure

```
scripts/
  ├── rotate-wallpaper.sh          # Main rotation script
  ├── download-space-wallpapers.sh # NASA APOD downloader
  └── configure.sh                 # Configuration tool
systemd/
  ├── wallpaper-rotator.service    # Service unit
  └── wallpaper-rotator.timer      # Timer unit
install.sh                          # Installer
uninstall.sh                        # Uninstaller
```

## Supported Environments

GNOME, KDE Plasma, XFCE, MATE, Cinnamon, feh (window managers)

## Uninstall

```bash
./uninstall.sh
```

## License

MIT - See [LICENSE](LICENSE)

