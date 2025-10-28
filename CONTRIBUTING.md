# Contributing to Space Wallpaper Rotator

First off, thank you for considering contributing to Space Wallpaper Rotator! 🌌

## How Can I Contribute?

### Reporting Bugs

Before creating bug reports, please check the existing issues to avoid duplicates. When you create a bug report, include as many details as possible:

- **Use a clear and descriptive title**
- **Describe the exact steps to reproduce the problem**
- **Provide specific examples**
- **Describe the behavior you observed and what you expected**
- **Include your system information**: Linux distro, desktop environment, versions
- **Include relevant logs** from `~/.cache/wallpaper-rotator.log`

### Suggesting Features

Feature suggestions are welcome! Please:

- **Use a clear and descriptive title**
- **Provide a detailed description of the suggested feature**
- **Explain why this feature would be useful**
- **List any alternative solutions or features you've considered**

### Pull Requests

1. **Fork the repository** and create your branch from `main`
2. **Follow the existing code style** (Bash best practices)
3. **Test your changes** on at least one desktop environment
4. **Update documentation** if needed (README.md, comments)
5. **Write clear commit messages**
6. **Ensure scripts remain POSIX-compatible where possible**

#### Coding Standards

- Use shellcheck to lint bash scripts
- Add comments for complex logic
- Use meaningful variable names
- Follow existing indentation (2 spaces)
- Keep scripts portable across common Linux distributions

### Desktop Environment Support

If you'd like to add support for a new desktop environment:

1. Add detection logic in `scripts/rotate-wallpaper.sh`
2. Add the wallpaper-setting command for that DE
3. Test thoroughly on that environment
4. Update the README with the newly supported DE

### Wallpaper Source Support

Want to add a new wallpaper source? Great!

1. Consider creating a new script like `download-[source]-wallpapers.sh`
2. Follow the existing pattern in `download-space-wallpapers.sh`
3. Add error handling and user feedback
4. Update README with the new source
5. Respect rate limits and terms of service

## Development Setup

```bash
# Clone your fork
git clone https://github.com/YOUR_USERNAME/space-wallpaper-rotator.git
cd space-wallpaper-rotator

# Install (for testing)
./install.sh

# Make changes to scripts
# Test your changes
# Run uninstall when done
./uninstall.sh
```

## Testing Checklist

Before submitting a PR, please test:

- [ ] Installation on a fresh system
- [ ] Wallpaper rotation works
- [ ] Timer starts and runs correctly
- [ ] Scripts handle errors gracefully
- [ ] Uninstallation removes everything cleanly
- [ ] No broken links in documentation

## Questions?

Feel free to open an issue with your question. We're happy to help!

## Code of Conduct

- Be respectful and inclusive
- Provide constructive feedback
- Focus on what is best for the community
- Show empathy towards other contributors

Thank you for contributing! 🚀✨

