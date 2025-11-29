# Cloudflare Pages Deployment Guide
# Run this after step3-git-setup.ps1

Write-Host "=== The Record Holds - Cloudflare Pages Deployment ===" -ForegroundColor Cyan
Write-Host ""

# Check if pushed to GitHub
$gitRemote = git remote -v 2>&1
if ($gitRemote -match "origin.*github") {
    Write-Host "✓ GitHub remote configured" -ForegroundColor Green
    $repoUrl = ($gitRemote | Select-String "origin.*github" | Select-Object -First 1) -replace ".*github.com[:/](.*?)\.git.*", 'https://github.com/$1'
    Write-Host "  Repository: $repoUrl" -ForegroundColor Cyan
} else {
    Write-Host "✗ No GitHub remote found. Run step3-git-setup.ps1 first." -ForegroundColor Red
    exit
}

Write-Host ""
Write-Host "=== Step-by-Step Cloudflare Setup ===" -ForegroundColor Yellow
Write-Host ""

Write-Host "1. LOGIN TO CLOUDFLARE" -ForegroundColor Cyan
Write-Host "   → https://dash.cloudflare.com/" -ForegroundColor White
Write-Host ""
Read-Host "Press Enter when you're logged in"

Write-Host ""
Write-Host "2. CREATE A PAGES PROJECT" -ForegroundColor Cyan
Write-Host "   a. Click 'Pages' in the left sidebar"
Write-Host "   b. Click 'Create a project'"
Write-Host "   c. Click 'Connect to Git'"
Write-Host "   d. Authorize GitHub if needed"
Write-Host "   e. Select your repository: record-holds"
Write-Host ""
Read-Host "Press Enter when repository is connected"

Write-Host ""
Write-Host "3. CONFIGURE BUILD SETTINGS" -ForegroundColor Cyan
Write-Host "   Project name: record-holds"
Write-Host "   Production branch: main"
Write-Host "   Framework preset: Astro" -ForegroundColor Green
Write-Host "   Build command: npm run build" -ForegroundColor Green
Write-Host "   Build output: dist" -ForegroundColor Green
Write-Host ""
Read-Host "Press Enter after configuring"

Write-Host ""
Write-Host "4. ADD ENVIRONMENT VARIABLES" -ForegroundColor Cyan
Write-Host "   Click 'Environment variables (advanced)'"
Write-Host ""

# Read from .env file
$envVars = @{}
Get-Content ".env" | ForEach-Object {
    if ($_ -match "^([^#][^=]+)=(.*)$") {
        $key = $matches[1].Trim()
        $value = $matches[2].Trim()
        if ($value) {
            $envVars[$key] = $value
        }
    }
}

Write-Host "   Add these variables:" -ForegroundColor Yellow
Write-Host ""
Write-Host "   Variable Name: SUBMIT_SECRET_TOKEN" -ForegroundColor White
Write-Host "   Value: $($envVars['SUBMIT_SECRET_TOKEN'])" -ForegroundColor Gray
Write-Host ""
Write-Host "   Variable Name: GITHUB_TOKEN" -ForegroundColor White
Write-Host "   Value: (your GitHub personal access token)" -ForegroundColor Gray
Write-Host ""
Write-Host "   Variable Name: REPO_OWNER" -ForegroundColor White
Write-Host "   Value: $($envVars['REPO_OWNER'])" -ForegroundColor Gray
Write-Host ""
Write-Host "   Variable Name: REPO_NAME" -ForegroundColor White
Write-Host "   Value: record-holds" -ForegroundColor Gray
Write-Host ""

Read-Host "Press Enter after adding all variables"

Write-Host ""
Write-Host "5. DEPLOY!" -ForegroundColor Cyan
Write-Host "   Click 'Save and Deploy'"
Write-Host "   Wait for build to complete (usually 2-3 minutes)"
Write-Host ""
Read-Host "Press Enter when deployment succeeds"

Write-Host ""
Write-Host "6. GET YOUR URL" -ForegroundColor Cyan
Write-Host "   Your site will be at: https://record-holds.pages.dev"
Write-Host "   (or a similar Cloudflare-provided URL)"
Write-Host ""
$siteUrl = Read-Host "Enter your Cloudflare Pages URL"

Write-Host ""
Write-Host "=== OPTIONAL: Custom Domain ===" -ForegroundColor Yellow
Write-Host ""
Write-Host "To use record-holds.org:"
Write-Host "1. Go to your Cloudflare Pages project"
Write-Host "2. Click 'Custom domains'"
Write-Host "3. Click 'Set up a custom domain'"
Write-Host "4. Enter: record-holds.org"
Write-Host "5. Follow DNS configuration instructions"
Write-Host ""

Write-Host "✓✓✓ DEPLOYMENT COMPLETE! ✓✓✓" -ForegroundColor Green
Write-Host ""
Write-Host "Your site is live at: $siteUrl" -ForegroundColor Cyan
Write-Host ""
Write-Host "Test the API:" -ForegroundColor Yellow
Write-Host ".\test-api.ps1 $siteUrl" -ForegroundColor White
Write-Host ""
Write-Host "The record will hold because the witnesses own the press." -ForegroundColor Magenta
Write-Host "First. Longest. Last. Locked." -ForegroundColor Magenta
