@echo off
REM ============================================================
REM  LinkedIn Auto-Post Bot - Automated Setup Script
REM  by Krishna Yada
REM
REM  Run: Double-click this file OR open CMD and type: setup.bat
REM ============================================================

title LinkedIn Auto-Post Bot - Setup Wizard
color 0B
cls

echo ============================================================
echo   LinkedIn Auto-Post Bot - Setup Wizard
echo   by Krishna Yada
echo ============================================================
echo.

REM Check Python
python --version >nul 2>&1
if %ERRORLEVEL% neq 0 (
    echo [!] Python 3 not found. Installing automatically...
    echo.

    REM Download Python installer using PowerShell
    echo Downloading Python 3.11.9...
    powershell -Command "[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12; Invoke-WebRequest -Uri 'https://www.python.org/ftp/python/3.11.9/python-3.11.9-amd64.exe' -OutFile '%TEMP%\python-installer.exe' -UseBasicParsing"

    if not exist "%TEMP%\python-installer.exe" (
        echo [ERROR] Download failed. Please install Python manually:
        echo   https://www.python.org/downloads/
        start https://www.python.org/downloads/
        echo.
        echo Install Python (check "Add to PATH"), then run this script again.
        pause
        exit /b 1
    )

    echo [OK] Downloaded successfully.
    echo Installing Python (this may take 1-2 minutes)...
    echo   - Adding to PATH automatically
    echo   - Installing pip
    echo.

    REM Install Python silently with PATH
    "%TEMP%\python-installer.exe" /quiet InstallAllUsers=0 PrependPath=1 Include_pip=1
    
    REM Refresh PATH for current session
    for /f "tokens=2*" %%A in ('reg query "HKCU\Environment" /v Path 2^>nul') do set "PATH=%%B;%PATH%"

    REM Clean up
    del "%TEMP%\python-installer.exe" >nul 2>&1

    REM Verify
    python --version >nul 2>&1
    if %ERRORLEVEL% neq 0 (
        echo [ERROR] Python installation may require a restart.
        echo Please close this window, restart your computer, and run this script again.
        pause
        exit /b 1
    )

    echo [OK] Python installed successfully!
    echo.
)

echo [OK] Python found.
echo.

REM ============================================================
REM STEP 1: Create LinkedIn Developer App
REM ============================================================
echo ------------------------------------------------------------
echo   STEP 1: Create LinkedIn Developer App
echo ------------------------------------------------------------
echo.
echo Opening LinkedIn Developer Portal...
echo.
echo   DO THIS IN THE BROWSER:
echo   1. Click 'Create App'
echo   2. App Name: anything (e.g., 'My AutoPost Bot')
echo   3. LinkedIn Page: Select your page (create one if needed)
echo   4. Logo: Upload any image
echo   5. Click 'Create App'
echo.
start https://www.linkedin.com/developers/apps/new
echo.
pause

REM ============================================================
REM STEP 2: Add Products
REM ============================================================
echo.
echo ------------------------------------------------------------
echo   STEP 2: Add Required Products
echo ------------------------------------------------------------
echo.
echo Opening your LinkedIn apps list...
echo.
echo   DO THIS:
echo   1. Click on your app
echo   2. Go to 'Products' tab
echo   3. Request access to:
echo      - 'Share on LinkedIn'
echo      - 'Sign In with LinkedIn using OpenID Connect'
echo   4. Accept the terms for both
echo.
start https://www.linkedin.com/developers/apps
echo.
pause

REM ============================================================
REM STEP 3: Set Redirect URL
REM ============================================================
echo.
echo ------------------------------------------------------------
echo   STEP 3: Set OAuth Redirect URL
echo ------------------------------------------------------------
echo.
echo   DO THIS:
echo   1. In your app, go to 'Auth' tab
echo   2. Under 'OAuth 2.0 settings'
echo   3. Add this Redirect URL:
echo.
echo      http://localhost:8080/callback
echo.
echo   4. Click 'Update'
echo   5. Copy your Client ID and Client Secret from this page
echo.
pause

REM ============================================================
REM STEP 4: Run Token Generator
REM ============================================================
echo.
echo ------------------------------------------------------------
echo   STEP 4: Generate LinkedIn Tokens
echo ------------------------------------------------------------
echo.
echo Running the token generator script...
echo You will need your Client ID and Client Secret ready.
echo.

cd /d "%~dp0.."
python get_linkedin_token.py

echo.
echo ------------------------------------------------------------
echo   SAVE THE VALUES SHOWN ABOVE!
echo ------------------------------------------------------------
echo.
pause

REM ============================================================
REM STEP 5: Create GitHub Repository
REM ============================================================
echo.
echo ------------------------------------------------------------
echo   STEP 5: Create GitHub Repository
echo ------------------------------------------------------------
echo.
echo Opening GitHub to create a new repository...
echo.
echo   DO THIS:
echo   1. Repository name: anything (e.g., 'linkedin-autopost')
echo   2. Set to PRIVATE (recommended)
echo   3. Do NOT add README (we have one)
echo   4. Click 'Create repository'
echo.
start https://github.com/new
echo.
pause

REM ============================================================
REM STEP 6: Add GitHub Secrets
REM ============================================================
echo.
echo ------------------------------------------------------------
echo   STEP 6: Add GitHub Secrets
echo ------------------------------------------------------------
echo.
set /p REPO_URL="Enter your repo URL (e.g., https://github.com/username/repo-name): "

REM Extract username/repo from URL
set "REPO_PATH=%REPO_URL:https://github.com/=%"
REM Remove trailing slash if any
if "%REPO_PATH:~-1%"=="/" set "REPO_PATH=%REPO_PATH:~0,-1%"

echo.
echo Opening GitHub Secrets page...
echo.
echo   ADD THESE 6 SECRETS (one at a time):
echo.
echo   1. LINKEDIN_ACCESS_TOKEN   = (from Step 4 output)
echo   2. LINKEDIN_PERSON_ID      = (from Step 4 output)
echo   3. LINKEDIN_CLIENT_ID      = (from Step 4 output)
echo   4. LINKEDIN_CLIENT_SECRET  = (from Step 4 output)
echo   5. LINKEDIN_REFRESH_TOKEN  = (from Step 4 output)
echo   6. GH_PAT                  = (GitHub Personal Access Token)
echo.
echo   For GH_PAT, create one at:
echo   https://github.com/settings/tokens/new
echo   (Select 'repo' scope, set 90 days expiry)
echo.
start %REPO_URL%/settings/secrets/actions/new
start https://github.com/settings/tokens/new
echo.
pause

REM ============================================================
REM STEP 7: Update GH_REPO in script
REM ============================================================
echo.
echo ------------------------------------------------------------
echo   STEP 7: Configure Repository Name
echo ------------------------------------------------------------
echo.

cd /d "%~dp0.."
if exist "post_to_linkedin.py" (
    powershell -Command "(Get-Content 'post_to_linkedin.py' -Raw) -replace 'YOUR_GITHUB_USERNAME/YOUR_REPO_NAME', '%REPO_PATH%' | Set-Content 'post_to_linkedin.py' -NoNewline"
    echo [OK] Updated GH_REPO to '%REPO_PATH%' in post_to_linkedin.py
) else (
    echo [WARNING] Could not find post_to_linkedin.py
    echo Manually update GH_REPO = "%REPO_PATH%" in the script
)

REM ============================================================
REM STEP 8: Push Code
REM ============================================================
echo.
echo ------------------------------------------------------------
echo   STEP 8: Push Code to GitHub
echo ------------------------------------------------------------
echo.
set /p GH_PAT="Enter your GH_PAT (GitHub Personal Access Token): "

cd /d "%~dp0.."
git init >nul 2>&1
git branch -M main
git add -A
git commit -m "Initial commit: LinkedIn Auto-Post Bot"
git remote remove origin >nul 2>&1
git remote add origin https://%GH_PAT%@github.com/%REPO_PATH%.git
git push -u origin main

if %ERRORLEVEL% equ 0 (
    echo.
    echo [OK] Code pushed successfully!
) else (
    echo.
    echo [ERROR] Push failed. Check your PAT has 'repo' scope.
)

REM ============================================================
REM STEP 9: Test Workflow
REM ============================================================
echo.
echo ------------------------------------------------------------
echo   STEP 9: Test Your Bot!
echo ------------------------------------------------------------
echo.
echo Opening GitHub Actions to trigger a test run...
echo.
echo   DO THIS:
echo   1. Click 'LinkedIn Auto Post' workflow on the left
echo   2. Click 'Run workflow' button
echo   3. Click the green 'Run workflow' button
echo   4. Wait 30 seconds, check your LinkedIn!
echo.
start %REPO_URL%/actions

REM ============================================================
REM DONE!
REM ============================================================
echo.
echo ============================================================
echo   SETUP COMPLETE!
echo ============================================================
echo.
echo   Your bot will auto-post every 2 days at 9:00 AM IST.
echo   Add more posts in the posts/ folder (day06.md, day07.md, etc.)
echo.
echo   Repo: %REPO_URL%
echo.
echo   Star the template if it helped you:
echo   https://github.com/yadakrishna245/Linkedin-Autopost-Template
echo.
pause
