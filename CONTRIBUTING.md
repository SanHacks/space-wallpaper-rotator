# Contributing

Contributions are welcome! Here's how you can help:

## Reporting Issues

Include:
- Clear title and description
- Steps to reproduce
- Expected vs actual behavior
- System info (Linux distro, DE)
- Relevant logs from `~/.cache/wallpaper-rotator.log`

## Pull Requests

1. Fork and create branch from `main`
2. Follow existing code style
3. Test on at least one DE
4. Update docs if needed
5. Use shellcheck to lint scripts

### Adding DE Support

1. Add detection in `scripts/rotate-wallpaper.sh`
2. Add wallpaper-setting command
3. Test thoroughly
4. Update README

### Adding Wallpaper Sources

1. Create new script following existing pattern
2. Handle errors gracefully
3. Respect API rate limits
4. Update README

## Development

```bash
git clone https://github.com/YOUR_USERNAME/space-wallpaper-rotator.git
cd space-wallpaper-rotator
./install.sh  # Test your changes
./uninstall.sh  # Clean up
```

## Testing Checklist

- [ ] Fresh install works
- [ ] Rotation functions
- [ ] Timer runs correctly
- [ ] Clean uninstall
- [ ] No broken docs

## Code of Conduct

Be respectful, provide constructive feedback, focus on what's best for the project.

