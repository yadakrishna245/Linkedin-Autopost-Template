<div align="center">

# 🚀 LinkedIn Auto-Post Template

### Automated LinkedIn Posting System — Ready to Use Template

[![LinkedIn](https://img.shields.io/badge/LinkedIn-Auto%20Post-0A66C2?style=for-the-badge&logo=linkedin&logoColor=white)](https://linkedin.com)
[![GitHub Actions](https://img.shields.io/badge/GitHub%20Actions-Automated-2088FF?style=for-the-badge&logo=github-actions&logoColor=white)](https://github.com/features/actions)
[![Python](https://img.shields.io/badge/Python-3.11-3776AB?style=for-the-badge&logo=python&logoColor=white)](https://python.org)

---

*Automate your LinkedIn posts with GitHub Actions. Zero cost. Zero maintenance. Set it up once, it posts forever.*

**⭐ If this template helped you, please give it a star! ⭐**

---

**Created by [Krishna Yada](https://github.com/krishnayada)**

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
10. [Step 7: Add GitHub Secrets](#-step-7-add-github-secrets)
11. [Step 8: Add Your Posts](#-step-8-add-your-posts)
12. [Step 9: Test the Workflow](#-step-9-test-the-workflow)
13. [Step 10: Customize Schedule](#-step-10-customize-schedule)
14. [Troubleshooting](#-troubleshooting)
15. [FAQ](#-faq)
16. [Project Structure](#-project-structure)

---

## 🎯 What is This?

This is a **ready-to-use template** that automatically posts content to your LinkedIn profile on a schedule using GitHub Actions (100% free).

**Perfect for:**
- Building your personal brand on autopilot
- Thought leadership content
- Sharing daily/weekly tips in your domain
- Consistent posting without manual effort

---

## ⚙️ How It Works

```
You write posts (day01.md, day02.md, day03.md...)
            │
            ▼
GitHub Actions runs on schedule (e.g., every 2 days)
            │
            ▼
Script picks the next post automatically
            │
            ▼
Posts to your LinkedIn via API
            │
            ▼
Updates tracker → Next run picks next post
```

---

## 📦 Prerequisites

Before starting, make sure you have:

- [ ] A **LinkedIn account** (personal profile)
- [ ] A **GitHub account** (free)
- [ ] **Python 3.x** installed on your computer (for one-time token generation)
- [ ] A web browser

**Time needed:** ~15 minutes for full setup

---

## 📝 Step 1: Create LinkedIn Company Page

> ⚠️ LinkedIn requires a Company Page to create a Developer App. This is just a requirement — it won't affect your personal profile.

### Steps:

1. Go to: **https://www.linkedin.com/company/setup/new/**

2. Click **"Company"** (first option)

3. Fill in the form:

   | Field | What to Enter |
   |-------|---------------|
   | **Name** | Anything (e.g., "YourName Tech") |
   | **LinkedIn URL** | Auto-generated from name |
   | **Website** | Your GitHub profile URL |
   | **Industry** | Information Technology & Services |
   | **Organization size** | 2-10 employees |
   | **Organization type** | Self-employed |
   | **Logo** | Upload any image (100x100px minimum) |
   | **Tagline** | Optional — can leave blank |

4. Check the **"I verify that I am authorized..."** checkbox

5. Click **"Create page"**

✅ **Done!** Remember the page name — you'll need it in Step 2.

---

## 🔧 Step 2: Create LinkedIn Developer App

### Steps:

1. Go to: **https://www.linkedin.com/developers/apps/new**

2. Fill in the form:

   | Field | What to Enter |
   |-------|---------------|
   | **App name** | Any name (e.g., "My Auto Post") |
   | **LinkedIn Page** | Select the page you created in Step 1 |
   | **Privacy policy URL** | `https://github.com/YOUR_USERNAME` |
   | **App logo** | Upload any square image (100x100px+) |

3. Check **"I have read and agree to these terms"**

4. Click **"Create app"**

✅ **Done!** You'll be taken to the app settings page.

### Get Your Credentials:

After creating the app, go to the **"Auth"** tab. You'll see:

- **Client ID** — copy this (looks like: `86abc12xyz`)
- **Primary Client Secret** — click the eye icon to reveal, then copy

📝 **Save both somewhere safe — you'll need them later!**

---

## 🛒 Step 3: Add API Products

Your app needs permission to post on LinkedIn.

### Steps:

1. On your app page, click the **"Products"** tab

2. Find and request these two products:

   | Product | Purpose |
   |---------|---------|
   | **Share on LinkedIn** | Allows posting content |
   | **Sign In with LinkedIn using OpenID Connect** | Allows getting your profile ID |

3. Click **"Request access"** for each one

4. They may ask you to accept terms — accept them

5. Wait for approval (usually **instant** or within a few minutes)

✅ **Done!** You should see both products under "Added products" at the top.

> 💡 If approval takes time, refresh the page after 2-3 minutes.

---

## 🔗 Step 4: Set Redirect URL

The redirect URL is where LinkedIn sends you back after authorization.

### Steps:

1. Go to the **"Auth"** tab of your app

2. Find **"Authorized redirect URLs for your app"**

3. Click the **✏️ pencil/edit icon**

4. Add this exact URL:
   ```
   http://localhost:8080/callback
   ```

5. Click **"Update"** or **"Add"** to save

✅ **Done!** Your Auth tab should now show the redirect URL.

---

## 🔐 Step 5: Generate Access Token

Now we'll get your access token (the key that lets the bot post as you).

### Option A: Using the Helper Script (Recommended)

1. Download/clone this template to your computer

2. Open Terminal/PowerShell in the template folder

3. Run:
   ```bash
   python get_linkedin_token.py
   ```

4. Enter your **Client ID** and **Client Secret** when asked

5. A browser window will open → **Sign in to LinkedIn** → Click **"Allow"**

6. The script will print all your secrets:
   ```
   LINKEDIN_ACCESS_TOKEN  = AQVs8TG3z9...
   LINKEDIN_PERSON_ID     = aBcDeFgHiJ
   LINKEDIN_CLIENT_ID     = 86abc12xyz
   LINKEDIN_CLIENT_SECRET = WPL_AP1.xxx...
   LINKEDIN_REFRESH_TOKEN = AQVs8TG3z9...
   ```

7. **Copy all these values** — you'll add them as GitHub Secrets

### Option B: Manual Method (if script doesn't work)

1. Open this URL in your browser (replace `YOUR_CLIENT_ID`):
   ```
   https://www.linkedin.com/oauth/v2/authorization?response_type=code&client_id=YOUR_CLIENT_ID&redirect_uri=http://localhost:8080/callback&scope=openid%20profile%20w_member_social
   ```

2. Sign in and click **"Allow"**

3. Browser will redirect to a URL like:
   ```
   http://localhost:8080/callback?code=XXXXXXXXXXXXXX
   ```
   *(Page will show an error — that's normal!)*

4. **Copy the `code` value** from the URL

5. Exchange the code for a token using this command (replace values):
   ```bash
   curl -X POST https://www.linkedin.com/oauth/v2/accessToken \
     -d "grant_type=authorization_code" \
     -d "code=YOUR_CODE_HERE" \
     -d "redirect_uri=http://localhost:8080/callback" \
     -d "client_id=YOUR_CLIENT_ID" \
     -d "client_secret=YOUR_CLIENT_SECRET"
   ```

6. Get your Person ID:
   ```bash
   curl -H "Authorization: Bearer YOUR_ACCESS_TOKEN" \
     "https://api.linkedin.com/v2/userinfo"
   ```
   The `"sub"` field = your Person ID.

---

## 📂 Step 6: Create GitHub Repository

### Steps:

1. Go to: **https://github.com/new**

2. Fill in:
   - **Repository name:** `linkedin-autopost` (or any name)
   - **Visibility:** Private (recommended) or Public
   - **DO NOT** initialize with README (we'll push our code)

3. Click **"Create repository"**

### Push the Template Code:

Open Terminal/PowerShell in the template folder and run:

```bash
git init
git add .
git commit -m "Initial commit: LinkedIn Auto-Post Bot"
git branch -M main
git remote add origin https://github.com/YOUR_USERNAME/YOUR_REPO_NAME.git
git push -u origin main
```

### Update the Script:

Before pushing, edit `post_to_linkedin.py` and change this line:
```python
GH_REPO = "YOUR_GITHUB_USERNAME/YOUR_REPO_NAME"
```
Replace with your actual GitHub username and repo name.

---

## 🔑 Step 7: Add GitHub Secrets

Secrets are encrypted environment variables that the bot uses to authenticate.

### Steps:

1. Go to your repo on GitHub

2. Click **Settings** (top menu)

3. Click **Secrets and variables** → **Actions** (left sidebar)

4. Click **"New repository secret"**

5. Add each secret one by one:

| # | Secret Name | Value | Where to Get It |
|---|-------------|-------|-----------------|
| 1 | `LINKEDIN_ACCESS_TOKEN` | The long token string | From Step 5 |
| 2 | `LINKEDIN_PERSON_ID` | Short alphanumeric ID | From Step 5 |
| 3 | `LINKEDIN_CLIENT_ID` | Your app's client ID | From Step 2 (Auth tab) |
| 4 | `LINKEDIN_CLIENT_SECRET` | Your app's client secret | From Step 2 (Auth tab) |
| 5 | `LINKEDIN_REFRESH_TOKEN` | Refresh token (if available) | From Step 5 |
| 6 | `GH_PAT` | GitHub Personal Access Token | See below |

### Creating GH_PAT (GitHub Personal Access Token):

1. Go to: **https://github.com/settings/tokens**
2. Click **"Generate new token (classic)"**
3. Give it a name: `LinkedIn Bot`
4. Set expiration: **90 days** or **No expiration**
5. Select scopes: ✅ **repo** (full control)
6. Click **"Generate token"**
7. **Copy the token immediately** (starts with `ghp_`)
8. Add it as the `GH_PAT` secret

✅ **Done!** All 6 secrets should now be listed in your repo settings.

---

## ✍️ Step 8: Add Your Posts

### Post File Format:

Create markdown files in the `posts/` folder:
```
posts/
├── day01.md    ← First post
├── day02.md    ← Second post
├── day03.md    ← Third post
├── ...
└── day30.md    ← Thirtieth post (then cycles back to day01)
```

### Rules:
- File name MUST be: `dayXX.md` (day01, day02, ... day99)
- Content is **plain text** — what you write is what gets posted
- Include hashtags directly in the content
- Keep posts under **3000 characters** (LinkedIn limit)
- Use emojis, line breaks, and formatting for engagement

### Example Post (`posts/day01.md`):
```
Hey LinkedIn! 👋

I'm excited to start sharing my journey in [your field].

Here's what I'll be posting about:
→ Tips and insights
→ Lessons learned
→ Industry trends

Follow along and let's grow together! 🚀

#YourHashtag #LinkedIn #FirstPost
```

### Tips for Engaging Posts:
- Start with a hook (question, bold statement, emoji)
- Use short paragraphs (1-2 lines max)
- Include a call-to-action ("What do you think? 👇")
- Add 3-5 relevant hashtags at the end
- Keep posts between 600-1500 characters for best engagement

---

## ▶️ Step 9: Test the Workflow

### Manual Test:

1. Go to your repo on GitHub

2. Click **"Actions"** tab

3. Click **"LinkedIn Auto Post"** workflow on the left

4. Click **"Run workflow"** dropdown → **"Run workflow"** button

5. Wait 30 seconds → Check your LinkedIn profile!

### If it works:
🎉 You should see the first post (day01.md) on your LinkedIn feed!

### If it fails:
- Click the failed run to see error logs
- Check [Troubleshooting](#-troubleshooting) section below

---

## ⏰ Step 10: Customize Schedule

Edit `.github/workflows/linkedin_post.yml` and change the cron expression:

```yaml
schedule:
  - cron: '30 3 */2 * *'  # Change this line
```

### Common Schedules:

| Schedule | Cron Expression | Description |
|----------|----------------|-------------|
| Every day at 9 AM IST | `'30 3 * * *'` | Daily posting |
| Every 2 days at 9 AM IST | `'30 3 */2 * *'` | Alternate days |
| Every 3 days at 9 AM IST | `'30 3 */3 * *'` | Every 3rd day |
| Weekdays only at 9 AM IST | `'30 3 * * 1-5'` | Mon-Fri |
| Mon, Wed, Fri at 9 AM IST | `'30 3 * * 1,3,5'` | 3 times/week |
| Every Sunday at 10 AM IST | `'30 4 * * 0'` | Weekly |

> 💡 **IST to UTC conversion:** IST is UTC+5:30. So 9:00 AM IST = 3:30 AM UTC.

### Cron Format:
```
┌───────── minute (0-59)
│ ┌─────── hour (0-23, UTC)
│ │ ┌───── day of month (1-31)
│ │ │ ┌─── month (1-12)
│ │ │ │ ┌─ day of week (0-6, 0=Sunday)
│ │ │ │ │
* * * * *
```

---

## 🔧 Troubleshooting

### Common Errors:

| Error | Cause | Fix |
|-------|-------|-----|
| `401 Unauthorized` | Token expired | Re-run `get_linkedin_token.py` and update the secret |
| `403 Forbidden` | Missing permissions | Check Products tab — ensure "Share on LinkedIn" is added |
| `422 Duplicate` | Same content posted twice | Normal — bot skips duplicates automatically |
| `No post content available` | Empty posts/ folder | Add .md files to posts/ folder |
| Workflow not triggering | Cron schedule issue | Try manual trigger first; cron runs on UTC time |

### Token Expired?

LinkedIn tokens expire every ~60 days. When it expires:

1. Run `get_linkedin_token.py` again on your computer
2. Copy the new `LINKEDIN_ACCESS_TOKEN`
3. Update the secret in GitHub (Settings → Secrets → Actions → Edit)

> 💡 If you set up `LINKEDIN_REFRESH_TOKEN` and `GH_PAT`, the bot will auto-refresh tokens!

### Workflow Not Running?

- GitHub disables cron workflows on repos with no activity for 60 days
- Solution: Push any commit or trigger manually once to re-enable

---

## ❓ FAQ

<details>
<summary><b>Is this free?</b></summary>
Yes! GitHub Actions is free for public repos and offers 2000 minutes/month for private repos.
</details>

<details>
<summary><b>Will LinkedIn ban me?</b></summary>
No, as long as you're posting your own original content at reasonable intervals (not spamming every hour). Posting once a day or every 2 days is perfectly fine.
</details>

<details>
<summary><b>Can I post images?</b></summary>
This template posts text-only content. Text posts actually get better organic reach on LinkedIn compared to image posts.
</details>

<details>
<summary><b>What happens after the last post?</b></summary>
The bot cycles back to day01 automatically. You can add more posts anytime.
</details>

<details>
<summary><b>Can I use this for multiple accounts?</b></summary>
Yes! Create a separate repo for each LinkedIn account with its own secrets and posts.
</details>

<details>
<summary><b>Do I need to keep my computer running?</b></summary>
No! Everything runs on GitHub's servers. Once set up, it works independently.
</details>

<details>
<summary><b>How do I stop the bot temporarily?</b></summary>
Go to Actions → Click the workflow → Click ⋯ (three dots) → Disable workflow.
To restart, click "Enable workflow".
</details>

---

## 📂 Project Structure

```
linkedin-autopost-template/
│
├── 📄 post_to_linkedin.py        # Main posting script
│   ├── Token refresh logic
│   ├── LinkedIn Posts API
│   ├── Sequential post picker
│   └── GitHub Secrets auto-update
│
├── 📄 get_linkedin_token.py      # One-time OAuth setup
│   ├── Local server for callback
│   ├── Token exchange
│   └── Person ID retrieval
│
├── 📄 last_posted_day.txt        # Tracks current day (auto-updated)
├── 📄 .gitignore                 # File exclusions
├── 📄 README.md                  # This file
│
├── 📁 posts/                     # Your content goes here
│   ├── day01.md                  # First post
│   ├── day02.md                  # Second post
│   ├── day03.md                  # Third post
│   ├── day04.md                  # Fourth post
│   ├── day05.md                  # Fifth post
│   └── ...                       # Add as many as you want!
│
└── 📁 .github/workflows/
    └── linkedin_post.yml         # GitHub Actions automation
```

---

## 🚀 Quick Start Checklist

```
□ Step 1:  Create LinkedIn Company Page
□ Step 2:  Create LinkedIn Developer App
□ Step 3:  Add "Share on LinkedIn" + "Sign In" products
□ Step 4:  Set redirect URL (http://localhost:8080/callback)
□ Step 5:  Run get_linkedin_token.py → get all tokens
□ Step 6:  Create GitHub repo → push this code
□ Step 7:  Add 6 GitHub Secrets
□ Step 8:  Add your posts to posts/ folder
□ Step 9:  Manual test from Actions tab
□ Step 10: Customize schedule (optional)
□ DONE!    Sit back and let it post automatically 🎉
```

---

## 📈 Tips for LinkedIn Growth

1. **Post consistently** — the algorithm rewards regular posters
2. **Engage with comments** on your posts within the first hour
3. **Use 3-5 hashtags** per post (not more)
4. **Ask questions** to encourage engagement
5. **Keep posts under 1500 characters** for best read-through rate
6. **Post between 8-10 AM** for maximum visibility
7. **Text-only posts** often outperform image posts organically

---

## 📄 License

This project is open source and free to use. No attribution required, but a ⭐ on the repo is appreciated!

---

<div align="center">

### ⭐ Star this repo if it helped you! ⭐

**Created with ❤️ by [Krishna Yada](https://github.com/krishnayada)**

*If you found this useful, share it with someone who's trying to build their LinkedIn presence!*

</div>
