# 🌌 Space Wallpaper Rotator

Automatically rotate stunning space wallpapers on your Linux desktop. Downloads beautiful astronomy images from NASA APOD and rotates them at customizable intervals.

![License](https://img.shields.io/badge/license-MIT-blue.svg)
![Platform](https://img.shields.io/badge/platform-Linux-lightgrey.svg)
![Shell](https://img.shields.io/badge/shell-bash-green.svg)

## ✨ Features

- 🌠 **Automatic Downloads** - Fetches stunning space images from NASA's Astronomy Picture of the Day
- 🔄 **Automatic Rotation** - Changes your wallpaper every minute (fully customizable)
- 🚀 **Multi-DE Support** - Works with GNOME, KDE Plasma, XFCE, MATE, Cinnamon, and more
- ⚙️ **Systemd Integration** - Runs automatically on boot, no manual intervention needed
- 📝 **Detailed Logging** - Track wallpaper changes with timestamps
- 🎨 **Easy Configuration** - Interactive configuration tool for all settings
- 🎯 **Smart Config** - Persistent configuration file with sensible defaults

## 📸 Wallpaper Sources

The system can download images from:
- **NASA APOD** (Astronomy Picture of the Day) - built-in downloader
- **NASA Image Library** - https://images.nasa.gov/
- **ESA Hubble Gallery** - https://esahubble.org/images/
- **James Webb Space Telescope** - https://webbtelescope.org/resource-gallery/images
- **Unsplash Space Collection** - https://unsplash.com/s/photos/space-wallpaper

## 🚀 Quick Start

### Prerequisites

- Linux with systemd
- Bash shell
- `curl` (for downloading wallpapers)
- One of: GNOME, KDE, XFCE, MATE, Cinnamon, or `feh`

### Installation

```bash
# Clone the repository
git clone https://github.com/SanHacks/space-wallpaper-rotator.git
cd space-wallpaper-rotator

# Run the installer
./install.sh

# Download initial wallpapers
./scripts/download-space-wallpapers.sh
```

That's it! Your wallpaper will now rotate automatically every minute.

## 🎮 Usage

### Basic Commands

```bash
# Interactive configuration (EASY!)
configure.sh

# Change wallpaper immediately
rotate-wallpaper.sh

# Download more NASA APOD wallpapers
download-space-wallpapers.sh

# Check rotation status
systemctl --user status wallpaper-rotator.timer

# View rotation log
tail -f ~/.cache/wallpaper-rotator.log

# Stop rotation
systemctl --user stop wallpaper-rotator.timer

# Start rotation
systemctl --user start wallpaper-rotator.timer

# Disable on boot
systemctl --user disable wallpaper-rotator.timer

# Enable on boot
systemctl --user enable wallpaper-rotator.timer
```

### Easy Configuration

The easiest way to customize settings:

```bash
configure.sh
```

This interactive tool lets you change:
- **Rotation interval** (1 minute, 5 minutes, 15 minutes, etc.)
- **Wallpaper directory** location
- **Enable/disable logging**
- **Download wallpapers** directly

### Manual Configuration

Edit the configuration file:
```bash
nano ~/.config/wallpaper-rotator/config
```

Options:
- `ROTATION_INTERVAL=1` - Change to any number of minutes
- `WALLPAPER_DIR` - Change wallpaper directory location
- `ENABLE_LOGGING` - Set to `true` or `false`

After editing the config, run:
```bash
configure.sh
```
Or manually update the timer and reload:
```bash
systemctl --user daemon-reload
systemctl --user restart wallpaper-rotator.timer
```

### Add Custom Wallpapers

Simply download any space images (JPG, PNG, WEBP) to:
```
~/Pictures/space-wallpapers/
```

They'll automatically be included in the rotation!

## 📂 Project Structure

```
space-wallpaper-rotator/
├── scripts/
│   ├── rotate-wallpaper.sh          # Main rotation script
│   ├── download-space-wallpapers.sh # NASA APOD downloader
│   └── configure.sh                 # Interactive configuration tool
├── systemd/
│   ├── wallpaper-rotator.service    # Systemd service unit
│   └── wallpaper-rotator.timer      # Systemd timer unit
├── config/
│   └── wallpaper-rotator.conf       # Default configuration template
├── install.sh                        # Installation script
├── uninstall.sh                      # Uninstallation script
├── README.md                         # This file
├── CONTRIBUTING.md                   # Contributing guidelines
├── GITHUB_SETUP.md                   # GitHub push instructions
└── LICENSE                           # MIT License
```

## 🖥️ Supported Desktop Environments

- ✅ GNOME / Ubuntu GNOME
- ✅ KDE Plasma
- ✅ XFCE
- ✅ MATE
- ✅ Cinnamon
- ✅ Any window manager with `feh`

## 🔧 Installation Details

The installer will:
1. Copy scripts to `~/.local/bin/`
2. Make scripts executable
3. Copy systemd units to `~/.config/systemd/user/`
4. Create wallpaper directory at `~/Pictures/space-wallpapers/`
5. Enable and start the timer
6. Download 10 initial wallpapers from NASA APOD

## 🗑️ Uninstallation

```bash
./uninstall.sh
```

This will:
- Stop and disable the timer
- Remove installed scripts
- Remove systemd units
- Keep your downloaded wallpapers (optional removal)

## 🐛 Troubleshooting

### Wallpaper not changing?

```bash
# Check timer status
systemctl --user status wallpaper-rotator.timer

# Check service logs
journalctl --user -u wallpaper-rotator.service -f

# Check rotation log
cat ~/.cache/wallpaper-rotator.log

# Test script manually
~/.local/bin/rotate-wallpaper.sh
```

### No wallpapers available?

```bash
# Download some wallpapers
~/.local/bin/download-space-wallpapers.sh

# Or manually add images to
ls ~/Pictures/space-wallpapers/
```

### Desktop environment not detected?

Install `feh` as a fallback:
```bash
# Ubuntu/Debian
sudo apt install feh

# Fedora
sudo dnf install feh

# Arch
sudo pacman -S feh
```

## 📝 Logs

- **Rotation log**: `~/.cache/wallpaper-rotator.log`
- **Systemd logs**: `journalctl --user -u wallpaper-rotator.service`

## 🤝 Contributing

Contributions are welcome! Feel free to:
- Report bugs
- Suggest features
- Submit pull requests
- Share your favorite space image sources

## 📜 License

MIT License - See [LICENSE](LICENSE) file for details

## 🌟 Acknowledgments

- **NASA** for the incredible APOD images
- **ESA/Hubble** for stunning telescope imagery
- The open-source community

## 💡 Tips

- For best results, use high-resolution images (1920x1080 or higher)
- The NASA APOD downloader skips videos automatically
- Images are selected randomly, so favorites may repeat
- Log file helps track which images are being used

## 🔮 Future Ideas

- [ ] Web UI for management
- [ ] Support for multiple wallpaper sources APIs
- [ ] Wallpaper metadata display (description, date, etc.)
- [ ] Favorite/skip functionality
- [ ] Multi-monitor support with different wallpapers
- [ ] Themes (space, nature, abstract, etc.)

---

**Enjoy your cosmic desktop!** 🚀✨

Made with ❤️ for space enthusiasts

