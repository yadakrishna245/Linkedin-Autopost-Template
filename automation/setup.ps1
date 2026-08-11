# ============================================================
#  LinkedIn Auto-Post Bot - Automated Setup Script
#  by Krishna Yada
#  
#  Run: Right-click -> Run with PowerShell
#  OR:  powershell -ExecutionPolicy Bypass -File setup.ps1
# ============================================================

Clear-Host
Write-Host "============================================================" -ForegroundColor Cyan
Write-Host "  LinkedIn Auto-Post Bot - Setup Wizard" -ForegroundColor Cyan
Write-Host "  by Krishna Yada" -ForegroundColor Cyan
Write-Host "============================================================" -ForegroundColor Cyan
Write-Host ""

# Check Python is installed
$python = $null
$pythonPaths = @(
    "python",
    "python3",
    "$env:LOCALAPPDATA\Programs\Python\Python311\python.exe",
    "$env:LOCALAPPDATA\Programs\Python\Python312\python.exe",
    "$env:LOCALAPPDATA\Programs\Python\Python310\python.exe"
)

foreach ($p in $pythonPaths) {
    try {
        $ver = & $p --version 2>&1
        if ($ver -match "Python 3") {
            $python = $p
            break
        }
    } catch {}
}

if (-not $python) {
    Write-Host "[!] Python 3 not found. Installing automatically..." -ForegroundColor Yellow
    Write-Host ""

    # Download Python installer
    $pythonVersion = "3.11.9"
    $installerUrl = "https://www.python.org/ftp/python/$pythonVersion/python-$pythonVersion-amd64.exe"
    $installerPath = "$env:TEMP\python-installer.exe"

    Write-Host "Downloading Python $pythonVersion..." -ForegroundColor Cyan
    try {
        [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
        Invoke-WebRequest -Uri $installerUrl -OutFile $installerPath -UseBasicParsing
        Write-Host "[OK] Downloaded successfully." -ForegroundColor Green
    } catch {
        Write-Host "[ERROR] Download failed. Please install Python manually:" -ForegroundColor Red
        Write-Host "  https://www.python.org/downloads/" -ForegroundColor Yellow
        Start-Process "https://www.python.org/downloads/"
        Read-Host "Press Enter to exit"
        exit 1
    }

    # Install Python silently (adds to PATH)
    Write-Host "Installing Python (this may take 1-2 minutes)..." -ForegroundColor Cyan
    Write-Host "  - Adding to PATH automatically" -ForegroundColor White
    Write-Host "  - Installing pip" -ForegroundColor White
    Write-Host ""

    Start-Process -FilePath $installerPath -ArgumentList "/quiet", "InstallAllUsers=0", "PrependPath=1", "Include_pip=1" -Wait

    # Refresh PATH
    $env:Path = [System.Environment]::GetEnvironmentVariable("Path", "Machine") + ";" + [System.Environment]::GetEnvironmentVariable("Path", "User")

    # Verify installation
    $python = $null
    foreach ($p in $pythonPaths) {
        try {
            $ver = & $p --version 2>&1
            if ($ver -match "Python 3") {
                $python = $p
                break
            }
        } catch {}
    }

    # Also check the default install location
    if (-not $python) {
        $defaultPath = "$env:LOCALAPPDATA\Programs\Python\Python311\python.exe"
        if (Test-Path $defaultPath) {
            $python = $defaultPath
        }
    }

    # Clean up installer
    Remove-Item $installerPath -Force -ErrorAction SilentlyContinue

    if (-not $python) {
        Write-Host "[ERROR] Python installation may require a restart." -ForegroundColor Red
        Write-Host "Please close this window, restart your computer, and run this script again." -ForegroundColor Yellow
        Read-Host "Press Enter to exit"
        exit 1
    }

    Write-Host "[OK] Python installed successfully!" -ForegroundColor Green
    Write-Host ""
}

Write-Host "[OK] Python found: $python" -ForegroundColor Green
Write-Host ""

# ============================================================
# STEP 1: Create LinkedIn Developer App
# ============================================================
Write-Host "------------------------------------------------------------" -ForegroundColor Yellow
Write-Host "  STEP 1: Create LinkedIn Developer App" -ForegroundColor Yellow
Write-Host "------------------------------------------------------------" -ForegroundColor Yellow
Write-Host ""
Write-Host "Opening LinkedIn Developer Portal..." -ForegroundColor White
Write-Host ""
Write-Host "  DO THIS IN THE BROWSER:" -ForegroundColor Cyan
Write-Host "  1. Click 'Create App'" -ForegroundColor White
Write-Host "  2. App Name: anything (e.g., 'My AutoPost Bot')" -ForegroundColor White
Write-Host "  3. LinkedIn Page: Select your page (create one if needed)" -ForegroundColor White
Write-Host "  4. Logo: Upload any image" -ForegroundColor White
Write-Host "  5. Click 'Create App'" -ForegroundColor White
Write-Host ""

Start-Process "https://www.linkedin.com/developers/apps/new"
Write-Host ""
Read-Host "Press Enter when you've created the app..."

# ============================================================
# STEP 2: Add Products
# ============================================================
Write-Host ""
Write-Host "------------------------------------------------------------" -ForegroundColor Yellow
Write-Host "  STEP 2: Add Required Products" -ForegroundColor Yellow
Write-Host "------------------------------------------------------------" -ForegroundColor Yellow
Write-Host ""
Write-Host "Opening your LinkedIn apps list..." -ForegroundColor White
Write-Host ""
Write-Host "  DO THIS:" -ForegroundColor Cyan
Write-Host "  1. Click on your app" -ForegroundColor White
Write-Host "  2. Go to 'Products' tab" -ForegroundColor White
Write-Host "  3. Request access to:" -ForegroundColor White
Write-Host "     - 'Share on LinkedIn'" -ForegroundColor Green
Write-Host "     - 'Sign In with LinkedIn using OpenID Connect'" -ForegroundColor Green
Write-Host "  4. Accept the terms for both" -ForegroundColor White
Write-Host ""

Start-Process "https://www.linkedin.com/developers/apps"
Write-Host ""
Read-Host "Press Enter when both products are added..."

# ============================================================
# STEP 3: Set Redirect URL
# ============================================================
Write-Host ""
Write-Host "------------------------------------------------------------" -ForegroundColor Yellow
Write-Host "  STEP 3: Set OAuth Redirect URL" -ForegroundColor Yellow
Write-Host "------------------------------------------------------------" -ForegroundColor Yellow
Write-Host ""
Write-Host "  DO THIS:" -ForegroundColor Cyan
Write-Host "  1. In your app, go to 'Auth' tab" -ForegroundColor White
Write-Host "  2. Under 'OAuth 2.0 settings'" -ForegroundColor White
Write-Host "  3. Add this Redirect URL:" -ForegroundColor White
Write-Host ""
Write-Host "     http://localhost:8080/callback" -ForegroundColor Green
Write-Host ""
Write-Host "  4. Click 'Update'" -ForegroundColor White
Write-Host "  5. Copy your Client ID and Client Secret from this page" -ForegroundColor White
Write-Host ""
Read-Host "Press Enter when redirect URL is set..."

# ============================================================
# STEP 4: Run Token Generator
# ============================================================
Write-Host ""
Write-Host "------------------------------------------------------------" -ForegroundColor Yellow
Write-Host "  STEP 4: Generate LinkedIn Tokens" -ForegroundColor Yellow
Write-Host "------------------------------------------------------------" -ForegroundColor Yellow
Write-Host ""
Write-Host "Running the token generator script..." -ForegroundColor White
Write-Host "You will need your Client ID and Client Secret ready." -ForegroundColor White
Write-Host ""

# Navigate to project root
$scriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$projectDir = Split-Path -Parent $scriptDir

Push-Location $projectDir
& $python "get_linkedin_token.py"
Pop-Location

Write-Host ""
Write-Host "------------------------------------------------------------" -ForegroundColor Green
Write-Host "  SAVE THE VALUES SHOWN ABOVE!" -ForegroundColor Green
Write-Host "------------------------------------------------------------" -ForegroundColor Green
Write-Host ""
Read-Host "Press Enter after you've copied all the values..."

# ============================================================
# STEP 5: Create GitHub Repository
# ============================================================
Write-Host ""
Write-Host "------------------------------------------------------------" -ForegroundColor Yellow
Write-Host "  STEP 5: Create GitHub Repository" -ForegroundColor Yellow
Write-Host "------------------------------------------------------------" -ForegroundColor Yellow
Write-Host ""
Write-Host "Opening GitHub to create a new repository..." -ForegroundColor White
Write-Host ""
Write-Host "  DO THIS:" -ForegroundColor Cyan
Write-Host "  1. Repository name: anything (e.g., 'linkedin-autopost')" -ForegroundColor White
Write-Host "  2. Set to PRIVATE (recommended)" -ForegroundColor White
Write-Host "  3. Do NOT add README (we have one)" -ForegroundColor White
Write-Host "  4. Click 'Create repository'" -ForegroundColor White
Write-Host ""

Start-Process "https://github.com/new"
Write-Host ""
Read-Host "Press Enter when repo is created..."

# ============================================================
# STEP 6: Add GitHub Secrets
# ============================================================
Write-Host ""
Write-Host "------------------------------------------------------------" -ForegroundColor Yellow
Write-Host "  STEP 6: Add GitHub Secrets" -ForegroundColor Yellow
Write-Host "------------------------------------------------------------" -ForegroundColor Yellow
Write-Host ""

$repoUrl = Read-Host "Enter your repo URL (e.g., https://github.com/username/repo-name)"
$repoUrl = $repoUrl.TrimEnd("/")

# Extract username/repo from URL
$repoPath = $repoUrl -replace "https://github.com/", ""

$secretsUrl = "$repoUrl/settings/secrets/actions/new"
Write-Host ""
Write-Host "Opening GitHub Secrets page..." -ForegroundColor White
Write-Host ""
Write-Host "  ADD THESE 6 SECRETS (one at a time):" -ForegroundColor Cyan
Write-Host ""
Write-Host "  1. LINKEDIN_ACCESS_TOKEN   = (from Step 4 output)" -ForegroundColor White
Write-Host "  2. LINKEDIN_PERSON_ID      = (from Step 4 output)" -ForegroundColor White
Write-Host "  3. LINKEDIN_CLIENT_ID      = (from Step 4 output)" -ForegroundColor White
Write-Host "  4. LINKEDIN_CLIENT_SECRET  = (from Step 4 output)" -ForegroundColor White
Write-Host "  5. LINKEDIN_REFRESH_TOKEN  = (from Step 4 output)" -ForegroundColor White
Write-Host "  6. GH_PAT                  = (GitHub Personal Access Token)" -ForegroundColor White
Write-Host ""
Write-Host "  For GH_PAT, create one at:" -ForegroundColor Yellow
Write-Host "  https://github.com/settings/tokens/new" -ForegroundColor Yellow
Write-Host "  (Select 'repo' scope, set 90 days expiry)" -ForegroundColor Yellow
Write-Host ""

Start-Process $secretsUrl
Start-Process "https://github.com/settings/tokens/new"
Write-Host ""
Read-Host "Press Enter when all 6 secrets are added..."

# ============================================================
# STEP 7: Update GH_REPO in script
# ============================================================
Write-Host ""
Write-Host "------------------------------------------------------------" -ForegroundColor Yellow
Write-Host "  STEP 7: Configure Repository Name" -ForegroundColor Yellow
Write-Host "------------------------------------------------------------" -ForegroundColor Yellow
Write-Host ""

$scriptDir2 = Split-Path -Parent $MyInvocation.MyCommand.Path
$projectDir2 = Split-Path -Parent $scriptDir2
$postScript = Join-Path $projectDir2 "post_to_linkedin.py"

if (Test-Path $postScript) {
    $content = Get-Content $postScript -Raw
    $content = $content -replace 'YOUR_GITHUB_USERNAME/YOUR_REPO_NAME', $repoPath
    Set-Content $postScript $content -NoNewline
    Write-Host "[OK] Updated GH_REPO to '$repoPath' in post_to_linkedin.py" -ForegroundColor Green
} else {
    Write-Host "[WARNING] Could not find post_to_linkedin.py" -ForegroundColor Yellow
    Write-Host "Manually update GH_REPO = `"$repoPath`" in the script" -ForegroundColor Yellow
}

# ============================================================
# STEP 8: Push Code
# ============================================================
Write-Host ""
Write-Host "------------------------------------------------------------" -ForegroundColor Yellow
Write-Host "  STEP 8: Push Code to GitHub" -ForegroundColor Yellow
Write-Host "------------------------------------------------------------" -ForegroundColor Yellow
Write-Host ""

$ghPat = Read-Host "Enter your GH_PAT (GitHub Personal Access Token)"
$pushUrl = "https://${ghPat}@github.com/${repoPath}.git"

Push-Location $projectDir2
git init 2>$null
git branch -M main
git add -A
git commit -m "Initial commit: LinkedIn Auto-Post Bot"
git remote remove origin 2>$null
git remote add origin $pushUrl
git push -u origin main

if ($LASTEXITCODE -eq 0) {
    Write-Host ""
    Write-Host "[OK] Code pushed successfully!" -ForegroundColor Green
} else {
    Write-Host ""
    Write-Host "[ERROR] Push failed. Check your PAT has 'repo' scope." -ForegroundColor Red
}
Pop-Location

# ============================================================
# STEP 9: Test Workflow
# ============================================================
Write-Host ""
Write-Host "------------------------------------------------------------" -ForegroundColor Yellow
Write-Host "  STEP 9: Test Your Bot!" -ForegroundColor Yellow
Write-Host "------------------------------------------------------------" -ForegroundColor Yellow
Write-Host ""
Write-Host "Opening GitHub Actions to trigger a test run..." -ForegroundColor White
Write-Host ""
Write-Host "  DO THIS:" -ForegroundColor Cyan
Write-Host "  1. Click 'LinkedIn Auto Post' workflow on the left" -ForegroundColor White
Write-Host "  2. Click 'Run workflow' button" -ForegroundColor White
Write-Host "  3. Click the green 'Run workflow' button" -ForegroundColor White
Write-Host "  4. Wait 30 seconds, check your LinkedIn!" -ForegroundColor White
Write-Host ""

Start-Process "$repoUrl/actions"

# ============================================================
# DONE!
# ============================================================
Write-Host ""
Write-Host "============================================================" -ForegroundColor Green
Write-Host "  SETUP COMPLETE!" -ForegroundColor Green
Write-Host "============================================================" -ForegroundColor Green
Write-Host ""
Write-Host "  Your bot will auto-post every 2 days at 9:00 AM IST." -ForegroundColor White
Write-Host "  Add more posts in the posts/ folder (day06.md, day07.md, etc.)" -ForegroundColor White
Write-Host ""
Write-Host "  Repo: $repoUrl" -ForegroundColor Cyan
Write-Host ""
Write-Host "  Star the template if it helped you:" -ForegroundColor Yellow
Write-Host "  https://github.com/yadakrishna245/Linkedin-Autopost-Template" -ForegroundColor Yellow
Write-Host ""
Read-Host "Press Enter to exit"
