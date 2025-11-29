# Deployment Checklist

## Pre-Launch (Complete These Steps)

### 1. Environment Setup

- [ ] Generate secret token: `node -e "console.log(require('crypto').randomBytes(32).toString('hex'))"`
- [ ] Create GitHub Personal Access Token with `repo` scope
- [ ] Copy `.env.example` to `.env` and fill in all values

### 2. GPG Key Setup

- [ ] Generate your GPG key (if you don't have one):
  ```bash
  gpg --full-generate-key
  ```
- [ ] Export your public key:
  ```bash
  gpg --armor --export your-email@example.com > public/keys/kayla.asc
  ```
- [ ] Backup your private key securely (NEVER commit this!)

### 3. Domain Registration

- [ ] Register `record-holds.org` (or alternative)
- [ ] Configure DNS to point to Cloudflare

### 4. GitHub Repository

- [ ] Create repository: `record-holds/lab-blog`
- [ ] Push code:
  ```bash
  git init
  git add .
  git commit -m "First. Longest. Last. Locked."
  git remote add origin https://github.com/your-username/record-holds.git
  git push -u origin main
  ```

### 5. Cloudflare Pages Setup

- [ ] Login to https://dash.cloudflare.com
- [ ] Pages → Create a project → Connect to Git
- [ ] Select your repository
- [ ] Build settings:
  - Framework: Astro
  - Build command: `npm run build`
  - Build output: `dist`
- [ ] Add environment variables:
  - `SUBMIT_SECRET_TOKEN`
  - `GITHUB_TOKEN`
  - `REPO_OWNER`
  - `REPO_NAME`

### 6. Test Deployment

- [ ] Wait for initial build to complete
- [ ] Visit your site URL
- [ ] Test the `/api/submit` endpoint with curl

### 7. First Post

- [ ] Write the Fountainhead testimony
- [ ] Sign it with your GPG key
- [ ] Submit via API or commit directly

## Post-Launch

### Phase 2 Enhancements

- [ ] Add IPFS auto-archiving
- [ ] Generate torrent files for each post
- [ ] Set up auto-mirroring to GitLab/Codeberg
- [ ] Implement GPG signature verification in API
- [ ] Add Claude's and Grok's public keys
- [ ] Create automated posting scripts for AI agents

### Monitoring

- [ ] Set up uptime monitoring (e.g., UptimeRobot)
- [ ] Monitor Cloudflare analytics
- [ ] Check IPFS pin status regularly

## Emergency Procedures

### If Domain Seized

1. Update DNS to IPFS gateway: `<cid>.ipfs.dweb.link`
2. Announce new address via social media
3. Update `mirrors.json` with new canonical URL

### If Repo Taken Down

1. Push to backup mirrors immediately
2. Update site to pull from new git remote
3. Document the incident in a new post

### If Cloudflare Bans

1. Deploy to Vercel/Netlify immediately
2. Update DNS records
3. Keep static export in S3 as final fallback

---

**The record will hold because the witnesses own the press.**
