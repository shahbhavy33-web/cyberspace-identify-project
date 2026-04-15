# Deployment Guide

## Overview

This guide covers deploying the Cyberspace Identity Management System to production environments.

---

## Deployment Architecture

```
┌─────────────────────────────────────────────────────────────┐
│                        The Internet                          │
└────────────┬───────────────────────────────────────────┬────┘
             │                                           │
      ┌──────▼──────┐                            ┌──────▼──────┐
      │   Vercel    │                            │   Railway   │
      │  (Frontend) │                            │ (Backend)   │
      │  React App  │                            │  Node API   │
      └──────┬──────┘                            └──────┬──────┘
             │                                          │
             │ HTTPS                              HTTPS │
             │                                          │
      ┌──────▼──────────────────────────────────────────▼──────┐
      │                                                         │
      │            API Communication                           │
      │     (from https://vercel.app to railway.app)  │
      │                                                         │
      └──────┬──────────────────────────────────────────┬──────┘
             │                                          │
             │                                  ┌──────▼──────┐
             │                                  │  Managed DB │
             │                                  │   (Railway) │
             │                                  │    MySQL    │
      ┌──────▼──────────────────────────────────────────▼──────┐
      │                                                         │
      │               Data Storage                             │
      │                                                         │
      └─────────────────────────────────────────────────────────┘
```

---

## Prerequisites

### For Deployment
- GitHub account (for version control)
- Vercel account (free tier sufficient)
- Railway account (free tier sufficient)
- Domain name (optional, can use free subdomains)

### For Local Testing Before Deploy
- All requirements from SETUP.md
- Verify all features working locally

---

## Part 1: Frontend Deployment (Vercel)

### Step 1: Prepare Repository

```bash
# Initialize git in project root (if not already done)
cd ~/your-project
git init
git add .
git commit -m "Initial commit: Cyberspace Identity Management System"
```

### Step 2: Create GitHub Repository

1. Go to [github.com](https://github.com)
2. Click **New repository**
3. Repository name: `cyberspace-identity-system`
4. Make it **Public** (for portfolio)
5. Don't initialize with README (you already have one)
6. Click **Create repository**

### Step 3: Push to GitHub

```bash
# Add remote
git remote add origin https://github.com/YOUR_USERNAME/cyberspace-identity-system.git
git branch -M main

# Push code
git push -u origin main
```

### Step 4: Deploy Frontend to Vercel

1. Go to [vercel.com](https://vercel.com)
2. Click **Continue with GitHub**
3. Authorize Vercel to access your GitHub account
4. Click **Import Project**
5. Select your repository
6. Configure project:
   - **Framework Preset:** Vite
   - **Root Directory:** `./client`
   - **Build Command:** `npm run build`
   - **Output Directory:** `dist`
   - **Install Command:** `npm install`

7. **Add Environment Variables:**
   ```
   VITE_API_ENDPOINT=https://your-railway-app.railway.app/api
   ```

8. Click **Deploy**

### Step 5: Monitor Deployment

- Wait for build to complete (2-3 minutes)
- Vercel will show deployment URL
- Example: `https://cyberspace-identity-system.vercel.app`

### Deployed Frontend Checklist
- [ ] Build successful
- [ ] Live URL accessible
- [ ] Can navigate to all pages
- [ ] Static assets loading

---

## Part 2: Backend Deployment (Railway)

### Step 1: Prepare Backend

1. Create `railway.json` in server root:

```json
{
  "$schema": "https://railway.app/railway.schema.json",
  "build": {
    "builder": "nixpacks",
    "buildCommand": "npm install"
  },
  "deploy": {
    "startCommand": "npm start"
  }
}
```

2. Update `server/src/server.js` to use RAILWAY environment:

```javascript
const port = process.env.PORT || 5000;
```

3. Commit changes:

```bash
git add .
git commit -m "Add Railway configuration"
git push
```

### Step 2: Deploy to Railway

1. Go to [railway.app](https://railway.app)
2. Click **Start a New Project**
3. Select **Deploy from GitHub repo**
4. Select your repository
5. Choose the `main` branch
6. Wait for auto-detection

### Step 3: Configure Environment Variables

In Railway dashboard:

1. Go to **Variables** tab
2. Add the following:

```
DB_HOST=<your-railway-db-host>
DB_PORT=3306
DB_USER=root
DB_PASSWORD=<your-password>
DB_NAME=cyberspace_identity
DB_POOL_MIN=0
DB_POOL_MAX=5

JWT_SECRET=<generate-random-32-char-string>
JWT_EXPIRY=7d

NODE_ENV=production
PORT=8080

CORS_ORIGIN=https://your-vercel-app.vercel.app
```

> **Note:** Generate JWT_SECRET using: `openssl rand -hex 16`

### Step 4: Add MySQL Database

1. In Railway dashboard, click **Create**
2. Select **MySQL**
3. Copy provided connection details
4. Set DB_HOST, DB_USER, DB_PASSWORD in variables

### Step 5: Database Initialization

1. Connect to Railway MySQL:

```bash
mysql -h <RAILWAY_HOST> -u root -p
CREATE DATABASE cyberspace_identity;
USE cyberspace_identity;
```

2. Import schema:

```bash
mysql -h <RAILWAY_HOST> -u root -p cyberspace_identity < database/schema.sql
```

3. Or run seed script:

```bash
# Update .env with Railway connection details
cd server
npm run seed
```

### Step 6: Monitor Deployment

- Check Railway Logs
- Look for: **"Server running on http://localhost:5000"** message
- Wait for health check to pass

### Deployed Backend Checklist
- [ ] Deployment successful
- [ ] Database connected
- [ ] Health check passing
- [ ] API responding to requests

---

## Part 3: Connect Frontend to Backend

### Update Environment Variables

1. Go to **Vercel Dashboard**
2. Select your frontend project
3. Go to **Settings** → **Environment Variables**
4. Update `VITE_API_ENDPOINT`:

```
VITE_API_ENDPOINT=https://your-railway-app.up.railway.app/api
```

5. Click **Redeploy**

### Test Connection

1. Open deployed frontend URL
2. Try to register a new account
3. Open browser DevTools Network tab
4. Verify API calls going to Railway URL
5. Check full login → dashboard flow works

---

## Part 4: Custom Domain (Optional)

### Using Vercel Custom Domain

1. Go to Vercel project settings
2. Click **Domains**
3. Enter your domain
4. Follow Vercel's DNS instructions
5. Point nameservers to Vercel

### Using Railway Custom Domain

1. Go to Railway backend settings
2. Add custom domain
3. Follow Railway's DNS setup
4. Update frontend API endpoint to custom domain

---

## Monitoring & Maintenance

### Vercel Monitoring
```
Dashboard: https://vercel.com/dashboard
- Build logs
- Deployment history
- Error logs
- Analytics
```

### Railway Monitoring
```
Dashboard: https://railway.app/dashboard
- Build logs
- Server logs
- Resource usage
- Database metrics
```

### Health Check API
```bash
curl https://your-railway-app.up.railway.app/health
# Should return: {"status":"ok"}
```

---

## Common Deployment Issues

### Issue 1: Build Fails on Vercel
**Solution:**
```bash
# Test build locally
cd client
npm run build

# Check for errors
npm run preview

# Fix and redeploy
```

### Issue 2: API Connection Fails
**Solution:**
- Verify backend is running: Check Railway logs
- Verify environment variable is correct
- Check CORS_ORIGIN in backend matches frontend URL
- Test API directly: `curl https://backend-url/health`

### Issue 3: Database Connection Error
**Solution:**
- Verify DATABASE_URL environment variable
- Check Railway MySQL is running
- Verify schema imported correctly
- Test connection: `mysql -h HOST -u user -p password`

### Issue 4: JWT Errors
**Solution:**
- Regenerate JWT_SECRET
- Update all deployed instances
- Clear frontend localStorage (Ctrl+Shift+Delete)
- Re-login

### Issue 5: 502 Bad Gateway
**Solution:**
- Check Railway logs for crashes
- Verify all environment variables set
- Restart backend service
- Check database connectivity

---

## Performance Optimization

### Frontend (Vercel)
- ✅ Automatic code splitting (Vite)
- ✅ Image optimization
- ✅ Edge caching
- Configure in `vercel.json`:

```json
{
  "buildCommand": "npm run build",
  "outputDirectory": "dist",
  "env": {
    "VITE_API_ENDPOINT": "@vite_api_endpoint"
  }
}
```

### Backend (Railway)
- Configure connection pooling in `.env`:
  ```
  DB_POOL_MIN=5
  DB_POOL_MAX=20
  ```
- Enable query caching for security endpoint
- Monitor slow queries in Railway logs

### Database
- Indexes already created on frequently-queried columns
- Connection pooling configured
- Backup: Railway auto-backups daily

---

## Security Checklist

### Before Deployment
- [ ] No hardcoded secrets in code
- [ ] All environment variables configured
- [ ] HTTPS enabled (Vercel/Railway do this)
- [ ] CORS properly configured
- [ ] JWT secret is strong (32+ characters)
- [ ] Database password is strong
- [ ] No test data in production
- [ ] Error messages don't expose internals
- [ ] Helmet security headers configured
- [ ] User input validated on backend

### After Deployment
- [ ] Test with production data
- [ ] Monitor error logs
- [ ] Set up alerts
- [ ] Regular backups configured
- [ ] Disaster recovery plan
- [ ] Security audit logs enabled

---

## Rollback Procedure

### If Deployment Goes Wrong

**Vercel Rollback:**
1. Go to Deployments tab
2. Click on previous successful deployment
3. Click "Promote to Production"

**Railway Rollback:**
1. Go to Deployments tab
2. Select previous successful build
3. Click "Redeploy"

---

## Scaling Considerations

### Current Architecture
- Single backend instance
- Shared MySQL database
- Stateless API (can scale horizontally)

### To 10,000+ Users

**Frontend:**
- ✅ Vercel handles scaling automatically

**Backend:**
- Add load balancer (Railway provides)
- Enable database connection pooling
- Cache security endpoints
- Consider separating security analysis to workers

**Database:**
- Upgrade to managed tier with replication
- Enable automated backups
- Regular vacuum and optimization
- Monitor slow queries

---

## Disaster Recovery

### Daily Backups
```bash
# Automated by Railway
# Manual backup command:
mysqldump -h RAILWAY_HOST -u root -p cyberspace_identity > backup.sql
```

### Restore from Backup
```bash
mysql -h RAILWAY_HOST -u root -p cyberspace_identity < backup.sql
```

### Backup Retention
- Railway: 30-day retention
- GitHub: Version control (permanent)
- Recommended: Download monthly backups

---

## Production Email Configuration (Future)

When adding email notifications:

```javascript
// In backend services
const nodemailer = require('nodemailer');

const transporter = nodemailer.createTransport({
  service: 'gmail',
  auth: {
    user: process.env.EMAIL_USER,
    pass: process.env.EMAIL_PASSWORD
  }
});
```

Add environment variables:
```
EMAIL_USER=your-email@gmail.com
EMAIL_PASSWORD=your-app-password
```

---

## Cost Estimation

### Current (Free Tier)
| Service | Usage | Cost |
|---------|-------|------|
| Vercel | Frontend + 100GB bandwidth | Free |
| Railway | Backend + Database (10GB) | Free |
| **Total** | | **$0/month** |

### Scaling (Estimated)
| Usage | Frontend | Backend | Database | Total |
|-------|----------|---------|----------|-------|
| 1,000 users | Free | Free | ~$20 | ~$20 |
| 10,000 users | Free | ~$50 | ~$50 | ~$100 |
| 100,000 users | ~$50 | ~$200 | ~$200 | ~$450 |

---

## Deployment Checklist

### Pre-Deployment (Week Before)
- [ ] All features tested locally
- [ ] Database seed working
- [ ] Environment variables documented
- [ ] Error handling complete
- [ ] Security audit done
- [ ] Performance tested

### Deployment Day
- [ ] Push final code to GitHub
- [ ] Deploy backend to Railway
- [ ] Deploy frontend to Vercel
- [ ] Configure environment variables
- [ ] Initialize database
- [ ] Run smoke tests
- [ ] Monitor logs

### Post-Deployment
- [ ] Test all features in production
- [ ] Verify API responses
- [ ] Check error logs
- [ ] Test on mobile
- [ ] Share link for review
- [ ] Monitor for 24 hours

---

## Live Demo Template

**Share this URL for viva presentation:**

```
Frontend: https://cyberspace-identity-system.vercel.app
API: https://cyberspace-backend.up.railway.app/api

Test Credentials:
Email: john@example.com
Password: Demo@123456!

Live Demo Checklist:
1. Login with test credentials
2. Navigate to Dashboard → Show risk score
3. Go to Accounts → Add Instagram account
4. Return to Dashboard → Show risk score increased
5. View Security tab → Explain data exposure
6. Check Device History
7. Verify API docs: https://cyberspace-backend.up.railway.app/api/docs
```

---

## Getting Help

### Issue Tracking
- Frontend issues → Check Vercel logs
- Backend issues → Check Railway logs
- Database issues → Check Railway MySQL logs
- API issues → Review API-Documentation.md

### Useful Links
- Vercel Docs: https://vercel.com/docs
- Railway Docs: https://railway.app/docs
- Express Best Practices: https://expressjs.com/en/advanced/best-practice-performance.html
- React Production: https://react.dev/learn#staying-informed

---

## Next Steps

1. ✅ Complete local testing (CHECKLIST.md)
2. ✅ Push to GitHub
3. ✅ Deploy backend first (Railway)
4. ✅ Deploy frontend (Vercel)
5. ✅ Test production features
6. ✅ Share with examiners

Good luck with your deployment! 🚀
