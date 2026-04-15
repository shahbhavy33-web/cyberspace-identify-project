# 🚀 Quick Run Guide

**System Status:** Ready to Run ✅  
**All 65+ files created and configured**

---

## 📋 Prerequisites Checklist

Before running, make sure you have:

- [ ] **Node.js 16+** - [Download](https://nodejs.org/) → Install → Restart terminal
- [ ] **npm 8+** - Comes with Node.js
- [ ] **MySQL 8.0+** - [Download](https://dev.mysql.com/downloads/mysql/) → Install & Start service

Verify:
```powershell
node --version      # Should show v16.0 or higher
npm --version       # Should show 8.0 or higher
mysql --version     # Should show 8.0 or higher
```

---

## 🏃 Run in Under 5 Minutes

### 1️⃣ Create Database (One-time only)

```powershell
# Connect to MySQL
mysql -u root -p

# Type your MySQL password when prompted

# Once inside MySQL prompt, type:
CREATE DATABASE cyberspace_identity;
EXIT;
```

### 2️⃣ Start Backend (Terminal 1)

```powershell
cd "c:\Users\shahb\OneDrive\Desktop\personal\cyberspace-identity-system\server"
npm run dev
```

**You should see:**
```
╔════════════════════════════════════════════════════════╗
║ 🛡️  Cyberspace Identity Management System             ║
║ Server running at: http://localhost:5000          ║
║ Environment: development                           ║
║ Database: cyberspace_identity                      ║
╚════════════════════════════════════════════════════════╝
```

### 3️⃣ Start Frontend (Terminal 2)

```powershell
cd "c:\Users\shahb\OneDrive\Desktop\personal\cyberspace-identity-system\client"
npm run dev
```

**You should see:**
```
VITE v4.3.0  ready in 234 ms

➜  Local:   http://localhost:5173
➜  press h to show help
```

### 4️⃣ Open Application

1. Go to: **http://localhost:5173**
2. Click **"Register"**
3. Fill form:
   - Full Name: `Test User`
   - Username: `testuser`
   - Email: `test@example.com`
   - Password: `Demo@123456!`
4. Click **Register** → Auto-login → Dashboard loads ✅

---

## 🌱 Populate Test Data (Optional)

If you want sample data:

```powershell
# Terminal 3 (while backend is running)
cd "c:\Users\shahb\OneDrive\Desktop\personal\cyberspace-identity-system\server"
npm run seed
```

**Test credentials after seeding:**
- Email: `john@example.com`
- Password: `Demo@123456!`

Plus 4 more test users - see [VIVA-NOTES.md](docs/VIVA-NOTES.md)

---

## 🎯 What You'll See

### Frontend (http://localhost:5173)
- ✅ Login/Register pages
- ✅ Dashboard with risk score
- ✅ Accounts page (link social media)
- ✅ Profile page (edit user info)
- ✅ Security page (risk analysis, device tracking)

### Backend (http://localhost:5000)
- ✅ API endpoints responding
- ✅ Database connected
- ✅ 15 REST API endpoints working

### Database
- ✅ 5 tables created
- ✅ Relationships defined
- ✅ Data persisting

---

## 🔍 Verify Everything Works

Test API endpoints:

```powershell
# Test login endpoint
curl -X POST http://localhost:5000/api/auth/login `
  -H "Content-Type: application/json" `
  -d '{
    "email": "test@example.com",
    "password": "Demo@123456!"
  }'

# Should return token in response
```

---

## ⚠️ If Something Doesn't Work

### "npm: The term 'npm' is not recognized"
→ Install Node.js from nodejs.org → Restart terminal

### "MySQL Connection Error"
→ Verify MySQL service is running

### "Port 5000 already in use"
→ Edit `server/.env` and change `PORT=5001`

### "CORS Error"
→ Ensure frontend running on port 5173 and backend on 5000

### "Module not found"
→ Run `npm install` in that directory

👉 **For full troubleshooting:** See [SETUP.md](docs/SETUP.md)

---

## 📁 Project Paths (Copy-Paste Ready)

```powershell
# Backend directory
cd "c:\Users\shahb\OneDrive\Desktop\personal\cyberspace-identity-system\server"

# Frontend directory
cd "c:\Users\shahb\OneDrive\Desktop\personal\cyberspace-identity-system\client"

# Root directory
cd "c:\Users\shahb\OneDrive\Desktop\personal\cyberspace-identity-system"
```

---

## 🎬 Demo Flow (5 Minutes)

1. **Register** (Show login works)
   - Fill form with any credentials
   - Click Register
   - Auto-login to dashboard

2. **Add Accounts** (Show risk increases)
   - Click "Accounts" page
   - Click "Add Account"
   - Select "Instagram"
   - Enter username, email
   - Save

3. **View Dashboard** (Show risk score)
   - Return to Dashboard
   - Show Risk Score increased
   - Show Exposure Score
   - Point out platform distribution chart

4. **Check Security** (Show monitoring)
   - Click "Security" page
   - Show risk level
   - Show password strength
   - Show breach alerts (simulated)
   - Show device history

5. **Test API** (Show backend works)
   - Get profile: `http://localhost:5000/api/user/profile` (needs token)
   - Show response in DevTools Network tab

---

## 📊 Architecture Running

```
YOUR BROWSER (http://localhost:5173)
    ↓ (API calls)
EXPRESS API (http://localhost:5000)
    ↓ (SQL queries)
MYSQL DATABASE (localhost:3306)
    ↓ (Data)
Browser displays Risk Analysis
```

---

## ✅ Success Checklist

After running everything:

- [ ] Backend started without errors
- [ ] Frontend started and loaded
- [ ] Can access http://localhost:5173
- [ ] Can register account
- [ ] Dashboard loads with user data
- [ ] Can add platform accounts
- [ ] Risk score displays
- [ ] Can edit profile
- [ ] API responds (DevTools Network tab)
- [ ] Database contains user data

---

## 🎓 Useful Links in Project

| File | Purpose |
|------|---------|
| [INDEX.md](INDEX.md) | Main navigation (start here) |
| [README.md](README.md) | Project overview |
| [SETUP.md](docs/SETUP.md) | Detailed setup with troubleshooting |
| [CHECKLIST.md](CHECKLIST.md) | Feature verification |
| [API-Documentation.md](docs/API-Documentation.md) | All 15 endpoints |
| [VIVA-NOTES.md](docs/VIVA-NOTES.md) | Interview preparation |

---

## 💾 Quick Commands Summary

```powershell
# Setup (one-time)
cd server && npm install
cd ../client && npm install

# Run backend
cd server && npm run dev

# Run frontend
cd client && npm run dev

# Generate test data
cd server && npm run seed

# Create database
mysql -u root -p
CREATE DATABASE cyberspace_identity;
```

---

## 🎉 You're Ready!

Everything is set up. Just:
1. Install Node.js (if needed)
2. Create MySQL database
3. Run the 3 commands above
4. Open http://localhost:5173

**That's it! Your app is running!** 🚀

---

**Questions?** Check [INDEX.md](INDEX.md) or [SETUP.md](docs/SETUP.md)  
**Ready for viva?** See [VIVA-NOTES.md](docs/VIVA-NOTES.md)  
**Want to deploy?** Read [DEPLOYMENT-GUIDE.md](DEPLOYMENT-GUIDE.md)
