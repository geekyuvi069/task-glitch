# Upload Cloned Repository to Your GitHub

## Step-by-Step Instructions

### Step 1: Create a New Repository on GitHub

1. Go to https://github.com/new
2. Repository name: `task-glitch` (or any name you prefer)
3. Choose **Public** or **Private**
4. **DO NOT** initialize with README, .gitignore, or license (we already have these)
5. Click **Create repository**

### Step 2: Update Remote in Your Local Repository

Replace `YOUR_USERNAME` with your actual GitHub username:

```bash
cd /home/geekyuvi/task-glitch

# Remove the old remote
git remote remove origin

# Add your new remote (replace YOUR_USERNAME with your GitHub username)
git remote add origin https://github.com/YOUR_USERNAME/task-glitch.git

# Verify the new remote
git remote -v
```

### Step 3: Push to Your GitHub

```bash
# Push all branches and commits to your repository
git push -u origin main
```

If you get an error about different histories, use:

```bash
git push -u origin main --force
```

⚠️ **Note:** Only use `--force` if you're sure you want to overwrite the remote repository.

---

## Quick Commands (Copy & Paste)

After creating your GitHub repository, run these commands:

```bash
cd /home/geekyuvi/task-glitch

# Remove old remote
git remote remove origin

# Add your remote (REPLACE YOUR_USERNAME)
git remote add origin https://github.com/YOUR_USERNAME/task-glitch.git

# Verify
git remote -v

# Push to your GitHub
git push -u origin main
```

---

## Alternative: Using SSH (if you have SSH keys set up)

If you prefer SSH instead of HTTPS:

```bash
git remote add origin git@github.com:YOUR_USERNAME/task-glitch.git
git push -u origin main
```

---

## Troubleshooting

### Error: "remote origin already exists"
```bash
git remote remove origin
git remote add origin https://github.com/YOUR_USERNAME/task-glitch.git
```

### Error: "failed to push some refs"
```bash
# Pull first (if needed)
git pull origin main --allow-unrelated-histories

# Then push
git push -u origin main
```

### Error: "repository not found"
- Make sure you created the repository on GitHub first
- Check that YOUR_USERNAME is correct
- Verify the repository name matches

---

## Verify Upload

After pushing, check your GitHub repository:
- All files should be visible
- README.md should display
- All commits should be in the history

