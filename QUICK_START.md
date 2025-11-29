# Quick Start Guide - The Record Holds

Run these scripts in order:

## ✓ Step 1: Environment Configuration

**Status:** COMPLETE

- `.env` file created with secure token
- **Action needed:** Add your GitHub token to `.env`

## Step 2: GPG Key Setup

```powershell
.\step2-setup-gpg.ps1
```

This will:

- Generate a GPG key (or use existing)
- Export public key to `public/keys/kayla.asc`
- Keep your private key safe

## Step 3: Git & GitHub Setup

```powershell
.\step3-git-setup.ps1
```

This will:

- Initialize git repository
- Create first commit
- Push to GitHub
- Guide you through repo creation

## Step 4: Cloudflare Deployment

```powershell
.\step4-cloudflare.ps1
```

This will:

- Walk you through Cloudflare Pages setup
- Configure environment variables
- Deploy your site live

## Test the API

```powershell
# Local testing
.\test-api.ps1

# Production testing
.\test-api.ps1 https://record-holds.pages.dev
```

---

## What You Need Before Starting

### For Step 2 (GPG)

- An email address for your key
- A strong passphrase

### For Step 3 (GitHub)

- GitHub account
- GitHub Personal Access Token:
  - Go to: https://github.com/settings/tokens/new
  - Select scopes: `repo` (full control)
  - Copy token and add to `.env` file

### For Step 4 (Cloudflare)

- Cloudflare account (free)
- GitHub connected to Cloudflare

---

**Total time: ~30 minutes**
**The record will hold.**
