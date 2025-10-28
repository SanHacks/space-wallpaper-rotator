# 🚀 Pushing to GitHub

Quick guide to push this repository to your GitHub account.

## Step 1: Create GitHub Repository

1. Go to https://github.com/new
2. Repository name: `space-wallpaper-rotator`
3. Description: `Automatic space wallpaper rotation system for Linux desktops`
4. Leave it **public** (or private if you prefer)
5. **DO NOT** initialize with README, .gitignore, or license (we already have these)
6. Click "Create repository"

## Step 2: Push to GitHub

Run these commands in the terminal:

```bash
# Add GitHub remote (replace with your actual repo URL if different)
git remote add origin https://github.com/SanHacks/space-wallpaper-rotator.git

# Push to GitHub
git push -u origin main
```

If you get authentication errors, you may need to use a Personal Access Token:

1. Go to: https://github.com/settings/tokens
2. Click "Generate new token (classic)"
3. Select scopes: `repo` (full control of private repositories)
4. Generate and copy the token
5. When prompted for password, use the token instead

## Step 3: Add Topics (Optional but Recommended)

On your GitHub repo page, click "⚙️ Settings" → "Topics":
- `linux`
- `wallpaper`
- `space`
- `astronomy`
- `nasa`
- `systemd`
- `bash`
- `desktop-customization`

## Step 4: Create a Banner Image (Optional)

Add a cool banner to your README:
1. Find a nice space image
2. Create a banner with the project name
3. Upload to repo or use external hosting
4. Add to top of README.md

## Alternative: Using SSH

If you prefer SSH authentication:

```bash
# Generate SSH key if you don't have one
ssh-keygen -t ed25519 -C "sifhufhisg@gmail.com"

# Add to ssh-agent
eval "$(ssh-agent -s)"
ssh-add ~/.ssh/id_ed25519

# Copy public key
cat ~/.ssh/id_ed25519.pub
```

Then:
1. Go to https://github.com/settings/keys
2. Click "New SSH key"
3. Paste your public key
4. Use SSH remote URL:

```bash
git remote add origin git@github.com:SanHacks/space-wallpaper-rotator.git
git push -u origin main
```

## Future Updates

After making changes:

```bash
git add .
git commit -m "Description of your changes"
git push
```

---

Happy coding! 🌌✨

