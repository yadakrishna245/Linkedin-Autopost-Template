# Automation Setup Guide

One-click setup wizard to get your LinkedIn Auto-Post Bot running in minutes.

---

## What's Inside

| File | Description |
|------|-------------|
| `setup.ps1` | PowerShell setup wizard (recommended) |
| `setup.bat` | CMD/Batch setup wizard (alternative) |

---

## How to Use

### Option 1: PowerShell (Recommended)

1. Open the `automation` folder
2. Right-click `setup.ps1` → **Run with PowerShell**

**OR** open PowerShell and run:
```powershell
powershell -ExecutionPolicy Bypass -File automation\setup.ps1
```

### Option 2: CMD Batch File

1. Open the `automation` folder
2. Double-click `setup.bat`

**OR** open CMD and run:
```cmd
automation\setup.bat
```

---

## What the Script Does (Step by Step)

The wizard guides you through 9 steps:

| Step | What Happens | Browser Opens? |
|------|-------------|:-:|
| 1 | Create LinkedIn Developer App | Yes |
| 2 | Add required products (Share on LinkedIn, OpenID Connect) | Yes |
| 3 | Set OAuth redirect URL to `http://localhost:8080/callback` | No |
| 4 | Generate LinkedIn tokens (runs `get_linkedin_token.py`) | Yes (for auth) |
| 5 | Create GitHub repository | Yes |
| 6 | Add 6 GitHub Secrets | Yes |
| 7 | Auto-update `GH_REPO` in `post_to_linkedin.py` | No |
| 8 | Push code to your GitHub repo | No |
| 9 | Open GitHub Actions to test | Yes |

---

## Auto-Install Features

### Python
- If Python is not installed, the script **automatically downloads and installs Python 3.11**
- Adds Python to PATH so it works from any terminal
- No manual download needed

### What You Need Before Running

- A Windows PC with internet connection
- A LinkedIn account
- A GitHub account
- That's it! Everything else is handled by the script

---

## Troubleshooting

### "Execution Policy" error on PowerShell
Run this first:
```powershell
Set-ExecutionPolicy -ExecutionPolicy Bypass -Scope CurrentUser
```
Or run the script with:
```powershell
powershell -ExecutionPolicy Bypass -File automation\setup.ps1
```

### Python installed but "not found" error
Close and reopen your terminal/PowerShell. The PATH needs to refresh.

### Git not found
Install Git from: https://git-scm.com/download/win
(The script uses git to push code)

### Browser doesn't open automatically
Copy the URL shown in the terminal and paste it in your browser manually.

### Token exchange failed
- Make sure Client ID and Client Secret are correct
- Make sure redirect URL is set to exactly: `http://localhost:8080/callback`
- Try running Step 4 again (the token script)

### Push to GitHub failed
- Make sure your GitHub PAT (Personal Access Token) has `repo` scope checked
- Create a new token at: https://github.com/settings/tokens/new

---

## Time Required

Total setup time: **5-10 minutes** (mostly waiting for LinkedIn product approval)

---

## After Setup

Your bot will:
- Auto-post every 2 days at 9:00 AM IST
- Cycle through posts in the `posts/` folder (day01.md, day02.md, etc.)
- Auto-refresh LinkedIn tokens when they expire
- Track which post was last sent in `last_posted_day.txt`

To add more posts, create files like `day06.md`, `day07.md`, etc. in the `posts/` folder.

---

Created by **Krishna Yada** | [Star this template](https://github.com/yadakrishna245/Linkedin-Autopost-Template)
