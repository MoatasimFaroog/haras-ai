# Quick Start Guide - Haras AI

## 🚀 Fastest Way to Get Started on Windows

### Step 1: Download
Download the latest release files:
- `haras-ai-windows.exe`
- `setup-windows.bat`
- `start-windows.bat`
- `.env.example`

### Step 2: Setup (First Time Only)
1. Put all downloaded files in the same folder
2. Double-click `setup-windows.bat`
3. Follow the prompts to configure your `.env` file

### Step 3: Run
Double-click `start-windows.bat`

That's it! The application will open at http://localhost:5000

---

## 📋 Requirements

### For Using the Executable
- Windows 10 or newer
- PostgreSQL database (can be on the same machine or remote)
- GitHub Personal Access Token (free from https://github.com/settings/tokens)

### For Building from Source
- Node.js 18 or higher
- All of the above

---

## 🔧 Configuration

Edit the `.env` file and set these required values:

```env
# Your PostgreSQL connection
DATABASE_URL=postgresql://user:password@localhost:5432/haras

# Create strong random strings for these
JWT_ACCESS_SECRET=your_random_string_here
JWT_REFRESH_SECRET=another_random_string_here
PWD_PEPPER=yet_another_random_string

# Get this from https://github.com/settings/tokens
GITHUB_TOKEN=ghp_your_token_here
```

---

## 🆘 Common Issues

### "Port 5000 is already in use"
Change `PORT=5000` to another port in your `.env` file (e.g., `PORT=3000`)

### "Cannot connect to database"
- Make sure PostgreSQL is running
- Check your `DATABASE_URL` is correct
- Verify database username and password

### ".env file not found"
Make sure the `.env` file is in the same directory as the executable

### "GitHub API error"
- Verify your `GITHUB_TOKEN` is valid
- Check token has `repo` and `read:user` permissions
- Make sure token hasn't expired

---

## 📚 Full Documentation

- Windows Setup: `SETUP_WINDOWS.md`
- Main README: `README.md`
- Project Repository: https://github.com/MoatasimFaroog/haras-ai

---

## 🎯 Features

✅ Secure authentication system
✅ Document OCR processing
✅ Odoo ERP integration
✅ GitHub Pull Requests viewer
✅ Bilingual interface (Arabic/English)
✅ Subscription management

---

Need help? Open an issue: https://github.com/MoatasimFaroog/haras-ai/issues
