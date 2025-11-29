# Git Setup Script for The Record Holds
# Run this after step2-setup-gpg.ps1

Write-Host "=== The Record Holds - Git Setup ===" -ForegroundColor Cyan
Write-Host ""

# Check if .env is configured
if (!(Test-Path ".env")) {
    Write-Host "✗ .env file not found! Run Step 1 first." -ForegroundColor Red
    exit
}

$envContent = Get-Content ".env" -Raw
if ($envContent -match "REPO_OWNER=\s*$") {
    Write-Host "⚠ Warning: REPO_OWNER is empty in .env" -ForegroundColor Yellow
    $repoOwner = Read-Host "Enter your GitHub username"
    (Get-Content ".env") -replace "REPO_OWNER=\s*$", "REPO_OWNER=$repoOwner" | Set-Content ".env"
} else {
    Write-Host "✓ .env configured" -ForegroundColor Green
}

# Check if GPG key exists
if (!(Test-Path "public\keys\kayla.asc")) {
    Write-Host "✗ GPG key not found! Run step2-setup-gpg.ps1 first." -ForegroundColor Red
    exit
} else {
    Write-Host "✓ GPG key found" -ForegroundColor Green
}

Write-Host ""
Write-Host "Initializing Git repository..." -ForegroundColor Cyan

# Initialize git if not already
if (!(Test-Path ".git")) {
    git init
    Write-Host "✓ Git initialized" -ForegroundColor Green
} else {
    Write-Host "✓ Git already initialized" -ForegroundColor Green
}

# Add all files
git add .

# Create first commit
Write-Host ""
Write-Host "Creating first commit..." -ForegroundColor Cyan
git commit -m "First. Longest. Last. Locked. - Initial commit"

Write-Host ""
Write-Host "✓ Local repository ready!" -ForegroundColor Green
Write-Host ""

# GitHub repo setup
Write-Host "=== GitHub Repository Setup ===" -ForegroundColor Cyan
Write-Host ""
Write-Host "Go to GitHub and create a new repository:" -ForegroundColor Yellow
Write-Host "1. Visit: https://github.com/new"
Write-Host "2. Repository name: record-holds"
Write-Host "3. Description: The Recognition-Failure Lab Notebook"
Write-Host "4. Keep it PUBLIC (for transparency)"
Write-Host "5. Do NOT initialize with README (we already have one)"
Write-Host "6. Click 'Create repository'"
Write-Host ""

$created = Read-Host "Have you created the GitHub repository? (y/n)"

if ($created -eq "y") {
    $username = Read-Host "Enter your GitHub username"
    
    Write-Host ""
    Write-Host "Adding remote..." -ForegroundColor Cyan
    git remote add origin "https://github.com/$username/record-holds.git"
    
    Write-Host ""
    Write-Host "Pushing to GitHub..." -ForegroundColor Cyan
    git push -u origin main
    
    Write-Host ""
    Write-Host "✓ Step 3 Complete! Code is on GitHub!" -ForegroundColor Green
    Write-Host ""
    Write-Host "Repository URL: https://github.com/$username/record-holds" -ForegroundColor Cyan
} else {
    Write-Host ""
    Write-Host "When you're ready, run these commands:" -ForegroundColor Yellow
    Write-Host "git remote add origin https://github.com/YOUR_USERNAME/record-holds.git"
    Write-Host "git push -u origin main"
}

Write-Host ""
Write-Host "Next: Run .\step4-cloudflare.ps1" -ForegroundColor Cyan
