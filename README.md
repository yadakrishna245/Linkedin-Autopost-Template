<div align="center">

# 🚀 LinkedIn Auto-Post Template

### Automated LinkedIn Posting System — Complete Beginner's Guide

[![LinkedIn](https://img.shields.io/badge/LinkedIn-Auto%20Post-0A66C2?style=for-the-badge&logo=linkedin&logoColor=white)](https://linkedin.com)
[![GitHub Actions](https://img.shields.io/badge/GitHub%20Actions-Automated-2088FF?style=for-the-badge&logo=github-actions&logoColor=white)](https://github.com/features/actions)
[![Python](https://img.shields.io/badge/Python-3.11-3776AB?style=for-the-badge&logo=python&logoColor=white)](https://python.org)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow?style=for-the-badge)](LICENSE)

---

*Automate your LinkedIn posts with GitHub Actions. Zero cost. Zero maintenance. Set it up once, it posts forever.*

**⭐ If this template helped you, please give it a star! ⭐**

---

**Created by [Krishna Yada](https://github.com/yadakrishna245)**

</div>

---

## 📋 Table of Contents

1. [What is This?](#-what-is-this)
2. [How It Works](#-how-it-works)
3. [Prerequisites](#-prerequisites)
4. [Step 1: Create LinkedIn Company Page](#-step-1-create-linkedin-company-page)
5. [Step 2: Create LinkedIn Developer App](#-step-2-create-linkedin-developer-app)
6. [Step 3: Add API Products](#-step-3-add-api-products)
7. [Step 4: Set Redirect URL](#-step-4-set-redirect-url)
8. [Step 5: Generate Access Token](#-step-5-generate-access-token)
9. [Step 6: Create GitHub Repository](#-step-6-create-github-repository)
10. [Step 7: Push Code to GitHub](#-step-7-push-code-to-github)
11. [Step 8: Add GitHub Secrets](#-step-8-add-github-secrets)
12. [Step 9: Add Your Posts](#-step-9-add-your-posts)
13. [Step 10: Test with GitHub Actions](#-step-10-test-with-github-actions)
14. [Step 11: Customize Schedule](#-step-11-customize-schedule)
15. [Step 12: Add Custom API Key (Optional)](#-step-12-add-custom-api-key-optional)
16. [Quick Setup (One-Click Automation)](#-quick-setup-one-click-automation)
17. [Troubleshooting](#-troubleshooting)
18. [FAQ](#-faq)
19. [Project Structure](#-project-structure)

---

## 🚀 Quick Setup (One-Click Automation)

**Don't want to follow 12 steps manually?** Use our automated setup wizard!

The `automation/` folder contains scripts that do EVERYTHING for you — opens the right websites, installs Python if missing, generates tokens, pushes code, and configures your bot automatically.

### How to Use

#### Windows (PowerShell — Recommended)
```powershell
# Right-click setup.ps1 → "Run with PowerShell"
# OR run from terminal:
powershell -ExecutionPolicy Bypass -File automation\setup.ps1
```

#### Windows (CMD/Batch)
```cmd
# Double-click setup.bat
# OR run from terminal:
automation\setup.bat
```

### What the Script Does Automatically

| Step | Action | You Do |
|------|--------|--------|
| 1 | Opens LinkedIn Developer Portal | Create your app |
| 2 | Opens Products page | Click "Request Access" |
| 3 | Shows redirect URL to copy | Paste it in LinkedIn |
| 4 | Runs token generator script | Enter Client ID/Secret |
| 5 | Opens GitHub new repo page | Create the repo |
| 6 | Opens Secrets page + PAT page | Add 6 secrets |
| 7 | Auto-updates `GH_REPO` in code | Nothing (automatic) |
| 8 | Pushes code to your repo | Enter your PAT |
| 9 | Opens Actions page | Click "Run workflow" |

### Auto-Install: Python

If Python is not installed on your system, the script will:
1. Download Python 3.11 from python.org
2. Install it silently with PATH configured
3. Continue with setup — no restart needed

> **Total time: 5-10 minutes** | See full guide: [`automation/GUIDE.md`](automation/GUIDE.md)

---

## 🎯 What is This?

This is a **ready-to-use template** that automatically posts content to your LinkedIn profile on a schedule using GitHub Actions (100% free).

**Perfect for:**
- Building your personal brand on autopilot
- Thought leadership content
- Sharing daily/weekly tips in your domain
- Consistent posting without manual effort
- Fetching data from external APIs and posting insights

---

## ⚙️ How It Works

```mermaid
flowchart TD
    A[📝 You write posts<br/>day01.md, day02.md, day03.md...] --> B
    B[⏰ GitHub Actions triggers<br/>on schedule every 2 days] --> C
    C[🐍 Python script runs<br/>picks next post from posts/ folder] --> D
    D{🔑 Token valid?}
    D -->|Yes| F[📤 Posts to LinkedIn<br/>via REST API]
    D -->|No| E[🔄 Auto-refresh token<br/>using refresh token]
    E --> F
    F --> G[✅ Post goes LIVE<br/>on your LinkedIn profile]
    G --> H[📊 Updates tracker<br/>last_posted_day.txt]
    H --> I[💾 Commits tracker<br/>back to GitHub repo]
    I --> J[🔁 Next run picks<br/>the next post automatically]

    style A fill:#1a1a2e,stroke:#0A66C2,color:#fff
    style B fill:#16213e,stroke:#2088FF,color:#fff
    style C fill:#0f3460,stroke:#3776AB,color:#fff
    style D fill:#533483,stroke:#9b59b6,color:#fff
    style E fill:#e94560,stroke:#c0392b,color:#fff
    style F fill:#0A66C2,stroke:#084d93,color:#fff
    style G fill:#27ae60,stroke:#1e8449,color:#fff
    style H fill:#2c3e50,stroke:#34495e,color:#fff
    style I fill:#2c3e50,stroke:#34495e,color:#fff
    style J fill:#1a1a2e,stroke:#0A66C2,color:#fff
```

### Setup Flow (One-Time)

```mermaid
flowchart LR
    A[🏢 Create LinkedIn App] --> B[🔐 Generate Tokens]
    B --> C[📦 Create GitHub Repo]
    C --> D[🔑 Add Secrets]
    D --> E[🚀 Push Code]
    E --> F[✅ Bot is LIVE!]

    style A fill:#0A66C2,stroke:#084d93,color:#fff
    style B fill:#e94560,stroke:#c0392b,color:#fff
    style C fill:#2c3e50,stroke:#34495e,color:#fff
    style D fill:#f39c12,stroke:#e67e22,color:#fff
    style E fill:#3776AB,stroke:#2c6090,color:#fff
    style F fill:#27ae60,stroke:#1e8449,color:#fff
```

---

## 📦 Prerequisites

Before starting, make sure you have:

- [ ] A **LinkedIn account** (personal profile)
- [ ] A **GitHub account** (free — create at https://github.com/signup)
- [ ] **Python 3.x** installed on your computer ([Download](https://www.python.org/downloads/))
- [ ] **Git** installed on your computer ([Download](https://git-scm.com/downloads))
- [ ] A web browser (Chrome, Edge, Firefox)

**Time needed:** ~15-20 minutes for full setup

---


## 📝 Step 1: Create LinkedIn Company Page

> ⚠️ LinkedIn requires a Company Page to create a Developer App. This is just a requirement — it won't affect your personal profile.

### Steps:

1. **Login** to your LinkedIn account

2. Go to: **https://www.linkedin.com/company/setup/new/**

3. Click **"Company"** (first option)

4. Fill in the form:

   | Field | What to Enter | Example |
   |-------|---------------|---------|
   | **Name** | Anything you want | "YourName Tech" |
   | **LinkedIn URL** | Auto-generated | yourname-tech |
   | **Website** | Any URL works | https://github.com/yourusername |
   | **Industry** | Choose relevant one | Information Technology |
   | **Organization size** | Any | 2-10 employees |
   | **Organization type** | Self-employed | Self-employed |
   | **Logo** | Any square image | Your profile photo works |
   | **Tagline** | Optional | Leave blank or add something |

5. ✅ Check the **"I verify that I am authorized..."** checkbox

6. Click **"Create page"**

✅ **Done!** Remember the page name — you'll need it in Step 2.

> 💡 This page is just a requirement. You don't need to use it or post on it.

---

## 🔧 Step 2: Create LinkedIn Developer App

### Steps:

1. Go to: **https://www.linkedin.com/developers/apps/new**

2. Fill in the form:

   | Field | What to Enter | Example |
   |-------|---------------|---------|
   | **App name** | Any name for your app | "My Auto Post" |
   | **LinkedIn Page** | Select page from Step 1 | "YourName Tech" |
   | **Privacy policy URL** | Any valid URL | `https://github.com/yourusername` |
   | **App logo** | Any square image (100x100px+) | Upload any image |

3. ✅ Check **"I have read and agree to these terms"**

4. Click **"Create app"**

✅ **Done!** You'll be taken to the app settings page.

### 🔑 Get Your Credentials (IMPORTANT — Save These!):

After creating the app, click the **"Auth"** tab:

```
┌─────────────────────────────────────────┐
│ Client ID:          86abc12xyz          │  ← COPY THIS
│ Primary Client Secret: WPL_AP1.xxxxx   │  ← COPY THIS (click eye icon first)
└─────────────────────────────────────────┘
```

📝 **Save both in a notepad — you'll need them later!**

---

## 🛒 Step 3: Add API Products

Your app needs permission to post on LinkedIn.

### Steps:

1. On your app page, click the **"Products"** tab (top menu)

2. You'll see a list of available products

3. Find and request **BOTH** of these:

   | Product Name | What It Does | Action |
   |-------------|--------------|--------|
   | **Share on LinkedIn** | Allows posting content to LinkedIn | Click "Request access" |
   | **Sign In with LinkedIn using OpenID Connect** | Allows getting your profile ID | Click "Request access" |

4. Accept any terms/agreements that pop up

5. Wait for approval — usually **instant** (refresh page after 1-2 minutes)

6. ✅ Both should now appear under **"Added products"** at the top

> 💡 If it says "Review in progress" — wait 2-3 minutes and refresh. These are auto-approved.

---

## 🔗 Step 4: Set Redirect URL

The redirect URL is where LinkedIn sends you back after you authorize the app.

### Steps:

1. Go to the **"Auth"** tab of your app

2. Scroll down to **"Authorized redirect URLs for your app"**

3. Click the **✏️ pencil/edit icon** on the right side

4. In the text box, enter exactly:
   ```
   http://localhost:8080/callback
   ```

5. Click **"Update"** or **"Add"** button

6. ✅ You should now see the URL listed:
   ```
   Authorized redirect URLs for your app
   http://localhost:8080/callback
   ```

> ⚠️ Make sure there's no space or trailing slash. It must be exactly `http://localhost:8080/callback`

---


## 🔐 Step 5: Generate Access Token

Now we'll get the access token — the key that allows the bot to post on your behalf.

### Option A: Using the Helper Script (Recommended for beginners)

1. Download this template folder to your computer

2. Open **Terminal** (Mac/Linux) or **PowerShell** (Windows):
   - Windows: Right-click in the folder → "Open in Terminal"
   - Or: Press `Win + R` → type `powershell` → navigate to folder

3. Run the script:
   ```bash
   python get_linkedin_token.py
   ```

4. It will ask for your credentials:
   ```
   Enter your LinkedIn Client ID: 86abc12xyz
   Enter your LinkedIn Client Secret: WPL_AP1.xxxxx
   ```

5. A **browser window** will open → Sign in to LinkedIn → Click **"Allow"**

6. The terminal will print all your secrets:
   ```
   ============================================================
     ADD THESE AS GITHUB SECRETS
   ============================================================

     LINKEDIN_ACCESS_TOKEN  = AQVs8TG3z9Qe5fzV4...
     LINKEDIN_PERSON_ID     = aBcDeFgHiJ
     LINKEDIN_CLIENT_ID     = 86abc12xyz
     LINKEDIN_CLIENT_SECRET = WPL_AP1.xxxxx
     LINKEDIN_REFRESH_TOKEN = AQXyz789...
   ```

7. **Copy ALL these values** — you'll need them in Step 8

### Option B: Manual Method (if script doesn't work)

1. Open this URL in your browser (replace `YOUR_CLIENT_ID` with your actual Client ID):
   ```
   https://www.linkedin.com/oauth/v2/authorization?response_type=code&client_id=YOUR_CLIENT_ID&redirect_uri=http://localhost:8080/callback&scope=openid%20profile%20w_member_social
   ```

2. Sign in and click **"Allow"**

3. Browser will redirect to a URL like:
   ```
   http://localhost:8080/callback?code=AQTmHDZ1mBxz6BrHup...
   ```
   *(Page will show an error — that's NORMAL! Just copy the URL)*

4. Copy the **code** value from the URL (everything after `?code=`)

5. Open PowerShell/Terminal and run (replace the placeholders):
   ```bash
   curl -X POST "https://www.linkedin.com/oauth/v2/accessToken" -d "grant_type=authorization_code&code=YOUR_CODE_HERE&redirect_uri=http://localhost:8080/callback&client_id=YOUR_CLIENT_ID&client_secret=YOUR_CLIENT_SECRET"
   ```

6. You'll get a JSON response with `access_token` — copy it

7. Get your Person ID:
   ```bash
   curl -H "Authorization: Bearer YOUR_ACCESS_TOKEN" "https://api.linkedin.com/v2/userinfo"
   ```
   The `"sub"` field in the response = your **Person ID**

---

## 📂 Step 6: Create GitHub Repository

### What is a GitHub Repository?

A repository (repo) is like a folder on GitHub that stores your code. GitHub Actions will run your bot from here for FREE.

### Steps to Create a Repo:

1. Go to: **https://github.com/new**

2. Fill in:
   | Field | Value |
   |-------|-------|
   | **Repository name** | `linkedin-autopost` (or any name you like) |
   | **Description** | Optional: "My LinkedIn auto-posting bot" |
   | **Visibility** | Public (free Actions) or Private |
   | **Initialize** | ❌ Do NOT check any boxes (no README, no .gitignore) |

3. Click **"Create repository"**

4. You'll see a page with setup instructions — keep this tab open!

✅ **Done!** Your empty repo is ready. Now let's push the code.

---

## 📤 Step 7: Push Code to GitHub

### First Time Git Setup (only needed once):

Open PowerShell/Terminal and set your identity:
```bash
git config --global user.name "Your Name"
git config --global user.email "your.email@example.com"
```

### Push This Template to Your Repo:

1. Open PowerShell/Terminal in the template folder

2. **IMPORTANT:** First, edit `post_to_linkedin.py` and change this line:
   ```python
   GH_REPO = "YOUR_GITHUB_USERNAME/YOUR_REPO_NAME"
   ```
   Replace with your actual username and repo name, e.g.:
   ```python
   GH_REPO = "johndoe/linkedin-autopost"
   ```

3. Run these commands one by one:
   ```bash
   # Initialize git in this folder
   git init

   # Set the branch name to main
   git branch -M main

   # Add all files
   git add .

   # Create your first commit
   git commit -m "Initial commit: LinkedIn Auto-Post Bot"

   # Connect to your GitHub repo (replace URL with yours!)
   git remote add origin https://github.com/YOUR_USERNAME/YOUR_REPO_NAME.git

   # Push the code
   git push -u origin main
   ```

4. If asked for credentials:
   - **Username:** Your GitHub username
   - **Password:** Use a Personal Access Token (NOT your password)
     - Create at: https://github.com/settings/tokens → Generate new token (classic)
     - Select scope: ✅ `repo`
     - Copy the token and use it as password

5. ✅ Refresh your GitHub repo page — you should see all the files!

### If You Made a Mistake:
```bash
# To re-push after fixing something:
git add .
git commit -m "Fix: updated config"
git push
```

---


## 🔑 Step 8: Add GitHub Secrets

GitHub Secrets are encrypted variables that your bot uses. They're hidden and secure — nobody can see them.

### How to Add a Secret:

1. Go to your repo on GitHub: `https://github.com/YOUR_USERNAME/YOUR_REPO`

2. Click **"Settings"** tab (top right, gear icon)

3. In the left sidebar, click **"Secrets and variables"** → then click **"Actions"**

4. Click the green **"New repository secret"** button

5. Enter the **Name** and **Value** (see table below)

6. Click **"Add secret"**

7. Repeat for ALL secrets

### Secrets You Need to Add:

| # | Secret Name | What to Paste | Where You Got It |
|---|-------------|---------------|-----------------|
| 1 | `LINKEDIN_ACCESS_TOKEN` | Long token starting with `AQ...` | From Step 5 output |
| 2 | `LINKEDIN_PERSON_ID` | Short ID like `vYcCJqWfWl` | From Step 5 output |
| 3 | `LINKEDIN_CLIENT_ID` | Your Client ID like `86o89kxb...` | From Step 2 (Auth tab) |
| 4 | `LINKEDIN_CLIENT_SECRET` | Secret starting with `WPL_AP1...` | From Step 2 (Auth tab) |
| 5 | `LINKEDIN_REFRESH_TOKEN` | Refresh token (if available) | From Step 5 output |
| 6 | `GH_PAT` | GitHub token starting with `ghp_...` | See below |

### How to Create GH_PAT (GitHub Personal Access Token):

1. Go to: **https://github.com/settings/tokens**

2. Click **"Generate new token"** → **"Generate new token (classic)"**

3. Fill in:
   - **Note:** `LinkedIn Bot`
   - **Expiration:** 90 days (or "No expiration")
   - **Scopes:** ✅ Check **`repo`** (Full control of private repositories)

4. Click **"Generate token"**

5. ⚠️ **COPY THE TOKEN IMMEDIATELY** — you won't see it again!
   (It starts with `ghp_`)

6. Go back to your repo → Settings → Secrets → Add it as `GH_PAT`

### ✅ Verify All Secrets Are Added:

After adding all 6, your secrets page should look like:
```
Repository secrets (6)
├── GH_PAT                    Updated just now
├── LINKEDIN_ACCESS_TOKEN     Updated just now
├── LINKEDIN_CLIENT_ID        Updated just now
├── LINKEDIN_CLIENT_SECRET    Updated just now
├── LINKEDIN_PERSON_ID        Updated just now
└── LINKEDIN_REFRESH_TOKEN    Updated just now
```

---

## ✍️ Step 9: Add Your Posts

### How Posts Work:

- Posts are stored as `.md` files in the `posts/` folder
- Named sequentially: `day01.md`, `day02.md`, `day03.md`, etc.
- The bot picks the next one each time it runs
- After the last post, it cycles back to `day01`

### Creating Post Files:

1. Go to the `posts/` folder in your repo

2. Create files named `dayXX.md`:
   ```
   posts/
   ├── day01.md    ← Posted first
   ├── day02.md    ← Posted second
   ├── day03.md    ← Posted third
   └── ...         ← Add as many as you want!
   ```

3. Write your post content directly in the file — what you write is what gets posted

### Example Post (`posts/day01.md`):
```
Hey LinkedIn! 👋

I'm excited to share my journey in tech.

Here's what I'll be posting about:
→ Industry insights
→ Tips and tricks
→ Lessons from real experience

Follow along! Let's grow together 🚀

What topics would you like me to cover? 👇

#YourField #LinkedIn #FirstPost
```

### Post Writing Tips:
- Keep posts **600-1500 characters** for best engagement
- Start with a **hook** (question, bold statement, emoji)
- Use **short paragraphs** (1-2 lines)
- End with a **question** to encourage comments
- Add **3-5 hashtags** at the end
- Use emojis sparingly but effectively

---

## ▶️ Step 10: Test with GitHub Actions

### What is GitHub Actions?

GitHub Actions is a free automation service. It runs your code on GitHub's servers on a schedule — no computer needed to be running!

### How to Run Your First Test:

1. Go to your repo: `https://github.com/YOUR_USERNAME/YOUR_REPO`

2. Click the **"Actions"** tab (top menu, looks like a play button ▶️)

3. You'll see **"LinkedIn Auto Post"** workflow on the left sidebar

4. Click on it

5. You'll see a blue banner: "This workflow has a `workflow_dispatch` event trigger"

6. Click **"Run workflow"** dropdown (right side)

7. Keep branch as `main`

8. Click the green **"Run workflow"** button

9. ⏳ Wait 20-30 seconds — refresh the page

10. You'll see a new run appear:
    - 🟡 Yellow circle = running
    - ✅ Green check = success!
    - ❌ Red X = failed (check logs)

### If Successful:
🎉 **Check your LinkedIn profile — your first post should be live!**

### If Failed — Check the Logs:

1. Click on the failed run (red X)
2. Click on the **"post"** job
3. Expand **"Post to LinkedIn"** step
4. Read the error message
5. Check [Troubleshooting](#-troubleshooting) section

### After Successful Test:

The bot will now run automatically on the schedule you set! No further action needed.

To verify the schedule is working, check the Actions tab after the next scheduled time.

---


## ⏰ Step 11: Customize Schedule

### How to Change Posting Frequency:

Edit `.github/workflows/linkedin_post.yml` and change the cron line:

```yaml
schedule:
  - cron: '30 3 */2 * *'  # ← Change this
```

### Common Schedules (copy-paste ready):

| Schedule | Cron Expression | When It Posts |
|----------|----------------|--------------|
| Every day at 9 AM IST | `'30 3 * * *'` | Daily |
| Every 2 days at 9 AM IST | `'30 3 */2 * *'` | Alternate days |
| Every 3 days at 9 AM IST | `'30 3 */3 * *'` | Every 3rd day |
| Weekdays only at 9 AM IST | `'30 3 * * 1-5'` | Mon to Fri |
| Mon, Wed, Fri at 9 AM IST | `'30 3 * * 1,3,5'` | 3x per week |
| Every Sunday at 10 AM IST | `'30 4 * * 0'` | Weekly (Sunday) |
| Twice daily (9 AM & 6 PM IST) | `'30 3,30 12 * * *'` | 2x per day |

### Understanding Cron Format:
```
┌───────── minute (0-59)
│ ┌─────── hour (0-23, in UTC)
│ │ ┌───── day of month (1-31)
│ │ │ ┌─── month (1-12)
│ │ │ │ ┌─ day of week (0=Sun, 1=Mon, ..., 6=Sat)
│ │ │ │ │
* * * * *
```

> 💡 **Time Zone:** GitHub Actions uses UTC. IST = UTC + 5:30.
> So **9:00 AM IST** = **3:30 AM UTC** = cron `30 3`

### How to Update Schedule:

1. Edit the file on GitHub: Click the file → pencil icon → edit → commit
2. Or edit locally and push:
   ```bash
   # Edit .github/workflows/linkedin_post.yml
   git add .
   git commit -m "Updated posting schedule"
   git push
   ```

---

## 🌐 Step 12: Add Custom API Key (Optional)

Want to **fetch data from external APIs** (news, trends, AI, weather, etc.) and include it in your posts? Here's how to add any API key.

### Adding a Custom API Key as GitHub Secret:

1. Go to repo → **Settings** → **Secrets and variables** → **Actions**
2. Click **"New repository secret"**
3. Name it (e.g., `NEWS_API_KEY`, `GROQ_API_KEY`, `OPENAI_API_KEY`)
4. Paste your API key as the value
5. Click **"Add secret"**

### Using the API Key in Your Script:

Edit `post_to_linkedin.py` and add at the top:

```python
# Custom API keys (add as GitHub Secrets)
NEWS_API_KEY = os.environ.get("NEWS_API_KEY", "").strip()
GROQ_API_KEY = os.environ.get("GROQ_API_KEY", "").strip()
OPENAI_API_KEY = os.environ.get("OPENAI_API_KEY", "").strip()
```

### Pass the Secret to the Workflow:

Edit `.github/workflows/linkedin_post.yml`, add your secret under the `env:` section:

```yaml
      - name: Post to LinkedIn
        run: python post_to_linkedin.py
        env:
          LINKEDIN_ACCESS_TOKEN: ${{ secrets.LINKEDIN_ACCESS_TOKEN }}
          LINKEDIN_PERSON_ID: ${{ secrets.LINKEDIN_PERSON_ID }}
          # ... existing secrets ...
          NEWS_API_KEY: ${{ secrets.NEWS_API_KEY }}        # ← Add your key
          GROQ_API_KEY: ${{ secrets.GROQ_API_KEY }}        # ← Add AI key
          OPENAI_API_KEY: ${{ secrets.OPENAI_API_KEY }}    # ← Add OpenAI key
```

### Example: Fetch News and Post

Create a new script `fetch_and_post.py`:

```python
import urllib.request
import json
import os

NEWS_API_KEY = os.environ.get("NEWS_API_KEY", "")

def fetch_trending_news():
    """Fetch latest tech news from NewsAPI."""
    url = f"https://newsapi.org/v2/top-headlines?category=technology&country=us&apiKey={NEWS_API_KEY}"
    req = urllib.request.Request(url)
    resp = urllib.request.urlopen(req)
    data = json.loads(resp.read().decode())
    
    articles = data.get("articles", [])[:3]
    
    post = "🔥 Today's Top Tech Headlines:\n\n"
    for i, article in enumerate(articles, 1):
        post += f"{i}. {article['title']}\n"
    
    post += "\nWhat are your thoughts? 👇\n\n#TechNews #Technology #Trending"
    return post
```

### Example: Use AI (Groq/OpenAI) to Generate Posts

```python
import urllib.request
import json
import os

GROQ_API_KEY = os.environ.get("GROQ_API_KEY", "")

def generate_ai_post(topic):
    """Generate a LinkedIn post using Groq AI."""
    payload = json.dumps({
        "model": "llama-3.3-70b-versatile",
        "messages": [
            {"role": "system", "content": "Write a professional LinkedIn post about the given topic. Keep it under 1000 characters with emojis and hashtags."},
            {"role": "user", "content": f"Write a LinkedIn post about: {topic}"}
        ],
        "temperature": 0.7,
        "max_tokens": 500
    }).encode()

    req = urllib.request.Request("https://api.groq.com/openai/v1/chat/completions", data=payload)
    req.add_header("Authorization", f"Bearer {GROQ_API_KEY}")
    req.add_header("Content-Type", "application/json")

    resp = urllib.request.urlopen(req)
    result = json.loads(resp.read().decode())
    return result["choices"][0]["message"]["content"]
```

### Popular APIs You Can Integrate:

| API | Purpose | Get Key At |
|-----|---------|-----------|
| [NewsAPI](https://newsapi.org) | Fetch trending news | newsapi.org |
| [Groq](https://groq.com) | AI content generation (free) | console.groq.com |
| [OpenAI](https://openai.com) | GPT content generation | platform.openai.com |
| [Google News RSS](https://news.google.com/rss) | News headlines (free, no key) | No key needed |
| [HackerNews API](https://github.com/HackerNews/API) | Tech news (free, no key) | No key needed |
| [Reddit API](https://www.reddit.com/dev/api/) | Trending topics | reddit.com/prefs/apps |

---

## 🔧 Troubleshooting

### Common Errors & Fixes:

| Error | What Went Wrong | How to Fix |
|-------|----------------|------------|
| `401 Unauthorized` | Token expired | Re-run `get_linkedin_token.py`, update `LINKEDIN_ACCESS_TOKEN` secret |
| `403 Forbidden` | Missing permissions | Go to Products tab → make sure "Share on LinkedIn" is added |
| `422 Duplicate` | Same content posted before | Normal behavior — bot skips and moves on |
| `No post content available` | No files in posts/ folder | Add .md files named day01.md, day02.md, etc. |
| `ModuleNotFoundError: nacl` | pynacl not installed | The workflow installs it automatically; only matters locally |
| Workflow not running on schedule | GitHub disabled it | Push any commit or trigger manually to re-enable |
| `Permission denied` on push | Wrong token | Use a PAT with `repo` scope as your password |

### Token Expired? (Every ~60 days)

1. Run `get_linkedin_token.py` again on your computer
2. Copy the new `LINKEDIN_ACCESS_TOKEN`
3. Go to repo → Settings → Secrets → Click on `LINKEDIN_ACCESS_TOKEN` → "Update"
4. Paste the new token → Save

> 💡 **Auto-fix:** If you set up `LINKEDIN_REFRESH_TOKEN` + `GH_PAT` correctly, the bot auto-refreshes tokens and you never need to do this manually!

### Workflow Stopped Running?

GitHub disables cron workflows on repos with no activity for 60 days.
Fix: Push any commit or trigger the workflow manually once.

---

## ❓ FAQ

<details>
<summary><b>Is this completely free?</b></summary>
Yes! GitHub Actions gives 2000 minutes/month for free. This bot uses ~30 seconds per run, so even daily posting uses only ~15 minutes/month.
</details>

<details>
<summary><b>Will LinkedIn ban my account?</b></summary>
No. You're posting your own original content at reasonable intervals. LinkedIn's API is designed for this. Don't post more than 2-3 times per day.
</details>

<details>
<summary><b>Can I post images or videos?</b></summary>
This template posts text-only. Text posts actually get better organic reach on LinkedIn. To add images, you'd need to modify the API calls (more complex).
</details>

<details>
<summary><b>What happens after the last post (e.g., day30)?</b></summary>
The bot automatically cycles back to day01 and starts over. Add more posts anytime!
</details>

<details>
<summary><b>Can I use this for multiple LinkedIn accounts?</b></summary>
Yes! Create a separate GitHub repo for each account with its own secrets and posts.
</details>

<details>
<summary><b>Do I need to keep my computer running?</b></summary>
No! GitHub's servers run the bot. Once set up, it works 24/7 independently.
</details>

<details>
<summary><b>How do I stop/pause the bot?</b></summary>
Go to Actions tab → Click the workflow → Click ⋯ (three dots) → "Disable workflow". Re-enable anytime with "Enable workflow".
</details>

<details>
<summary><b>Can I edit posts on GitHub directly?</b></summary>
Yes! Go to the posts/ folder on GitHub → click any file → click the pencil icon → edit → commit.
</details>

<details>
<summary><b>How do I add more posts later?</b></summary>
Create new day files (day06.md, day07.md, etc.) either locally and push, or directly on GitHub (Add file → Create new file).
</details>

---

## 📂 Project Structure

```
linkedin-autopost-template/
│
├── 📄 post_to_linkedin.py        # Main posting engine
│   ├── Reads next post from posts/ folder
│   ├── Posts to LinkedIn via REST API
│   ├── Auto-refreshes expired tokens
│   └── Updates GitHub Secrets automatically
│
├── 📄 get_linkedin_token.py      # One-time setup helper
│   ├── Opens browser for LinkedIn OAuth
│   ├── Catches callback with auth code
│   ├── Exchanges code for access token
│   └── Prints all required secrets
│
├── 📄 last_posted_day.txt        # Tracks progress (auto-updated)
├── 📄 .gitignore                 # Files to ignore in git
├── 📄 README.md                  # This guide
│
├── 📁 posts/                     # Your content lives here
│   ├── day01.md                  # ← First post
│   ├── day02.md                  # ← Second post
│   ├── day03.md                  # ← Third post
│   ├── day04.md                  # ← Fourth post
│   ├── day05.md                  # ← Fifth post
│   └── dayXX.md                  # ← Add as many as you want!
│
├── 📁 automation/                # One-click setup wizard
│   ├── setup.ps1                 # PowerShell setup (auto-installs Python)
│   ├── setup.bat                 # CMD/Batch setup (auto-installs Python)
│   └── GUIDE.md                  # How to use the automation scripts
│
└── 📁 .github/workflows/
    └── linkedin_post.yml         # GitHub Actions automation config
```

---

## 🚀 Quick Start Checklist

```
□ Step 1:   Create LinkedIn Company Page
□ Step 2:   Create LinkedIn Developer App → Note Client ID & Secret
□ Step 3:   Add "Share on LinkedIn" + "Sign In with OpenID" products
□ Step 4:   Set redirect URL: http://localhost:8080/callback
□ Step 5:   Run get_linkedin_token.py → Copy all tokens
□ Step 6:   Create GitHub repository
□ Step 7:   Update GH_REPO in script → Push code to GitHub
□ Step 8:   Add all 6 GitHub Secrets
□ Step 9:   Add your posts to posts/ folder (day01.md, day02.md...)
□ Step 10:  Test from Actions tab → Verify post on LinkedIn
□ Step 11:  (Optional) Customize posting schedule
□ Step 12:  (Optional) Add API keys for dynamic content
□ DONE!     Your bot runs automatically forever! 🎉
```

---

## 📈 LinkedIn Growth Tips

1. **Consistency is king** — the algorithm rewards regular posters
2. **Engage with comments** on your posts within the first hour
3. **Use 3-5 hashtags** per post (more = less reach)
4. **Ask questions** at the end to drive comments
5. **Keep posts under 1500 chars** for best read-through rates
6. **Post between 8-10 AM** your audience's timezone
7. **Text posts** often outperform image posts organically
8. **First line matters** — it's the hook that makes people click "see more"

---

## 📄 License

MIT License — Free to use, modify, and distribute. No attribution required.

But a ⭐ on the repo makes my day!

---

<div align="center">

### ⭐ Star this repo if it helped you! ⭐

**Created with ❤️ by [Krishna Yada](https://github.com/yadakrishna245)**

*Share this template with anyone trying to build their LinkedIn presence!*

---

*Have questions? Open an issue on this repo and I'll help!*

</div>
