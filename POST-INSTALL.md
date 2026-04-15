# 🚀 Post-Installation Quick Start

**After Node.js and MySQL are installed, use this guide**

---

## ✅ Verify Installations

Open PowerShell and run:

```powershell
# Check Node.js
node --version

# Check npm
npm --version

# Check MySQL
mysql --version
```

All three should return version numbers (v16+, 8+, 8.0+).

If any shows "not recognized", you need to restart PowerShell or reinstall.

---

## 📋 5-Minute Execution Plan

### 1️⃣ Create Database (1 minute)

```powershell
mysql -u root -p

# You'll be prompted for password
# If no password was set, just press Enter

# Once inside MySQL, type these commands:
CREATE DATABASE cyberspace_identity;
EXIT;
```

### 2️⃣ Install Backend Dependencies (1 minute)

```powershell
cd "c:\Users\shahb\OneDrive\Desktop\personal\cyberspace-identity-system\server"
npm install
# Wait for "added X packages" message
```

### 3️⃣ Install Frontend Dependencies (1 minute)

```powershell
cd "c:\Users\shahb\OneDrive\Desktop\personal\cyberspace-identity-system\client"
npm install
# Wait for "added X packages" message
```

### 4️⃣ Start Backend (Terminal 1)

```powershell
cd "c:\Users\shahb\OneDrive\Desktop\personal\cyberspace-identity-system\server"
npm run dev
```

**✅ You'll see:**
```
╔════════════════════════════════════════════════════════╗
║ 🛡️  Cyberspace Identity Management System             ║
║ Server running at: http://localhost:5000          ║
║ Environment: development                           ║
║ Database: cyberspace_identity                      ║
╚════════════════════════════════════════════════════════╝
```

👉 **Leave this terminal open!**

### 5️⃣ Start Frontend (Terminal 2)

**Open a NEW PowerShell window and type:**

```powershell
cd "c:\Users\shahb\OneDrive\Desktop\personal\cyberspace-identity-system\client"
npm run dev
```

**✅ You'll see:**
```
VITE v4.3.0  ready in 234 ms

➜  Local:   http://localhost:5173
➜  press h to show help
```

👉 **Leave this terminal open too!**

---

## 🎊 It's Running!

**What you now have:**

| Service | URL | Status |
|---------|-----|--------|
| Frontend | http://localhost:5173 | ✅ Running |
| Backend | http://localhost:5000 | ✅ Running |
| Database | localhost:3306 | ✅ Connected |

---

## 🧪 Test It

1. Open: http://localhost:5173
2. Click "Register"
3. Fill form:
   - Full Name: `Test User`
   - Username: `testuser`
   - Email: `test@example.com`
   - Password: `Demo@123456!`
4. Click "Register"

**🎉 You'll be logged in and see the Dashboard!**

---

## 🌱 Populate Test Data (Optional)

**Terminal 3:**

```powershell
cd "c:\Users\shahb\OneDrive\Desktop\personal\cyberspace-identity-system\server"
npm run seed
```

**Test Credentials:**
```
Email: john@example.com
Password: Demo@123456!
```

Plus 4 more users - check VIVA-NOTES.md for all credentials.

---

## 🎯 What To Do Next

### Immediate (Next 30 minutes)
1. ✅ Test all 6 pages
2. ✅ Add some platform accounts
3. ✅ Watch risk score change
4. ✅ Check the Dashboard

### Short Term (Next 1-2 hours)
1. ✅ Read [docs/VIVA-NOTES.md](docs/VIVA-NOTES.md)
2. ✅ Practice the demo script
3. ✅ Review [docs/System-Architecture.md](docs/System-Architecture.md)

### Medium Term (Next few days)
1. ✅ Deploy to Vercel + Railway
2. ✅ Practice viva presentation
3. ✅ Test with examiners

---

## 📚 Documentation Reference

| When | What | File |
|------|------|------|
| You just started | Quick overview | [QUICK-RUN.md](QUICK-RUN.md) |
| You want details | Complete guide | [docs/SETUP.md](docs/SETUP.md) |
| You need API info | Endpoints reference | [docs/API-Documentation.md](docs/API-Documentation.md) |
| Preparing for viva | Interview material | [docs/VIVA-NOTES.md](docs/VIVA-NOTES.md) |
| Deploying to production | Deployment guide | [DEPLOYMENT-GUIDE.md](DEPLOYMENT-GUIDE.md) |

---

## ⚠️ Common Issues

### "Cannot connect to database"
```
Error: Error: connect ECONNREFUSED 127.0.0.1:3306
```

**Solution:**
- Start MySQL service
- Windows: Open Services app → Right-click MySQL → Start
- Check password in server/.env matches your MySQL password

### "Port already in use"
```
Error: listen EADDRINUSE: address already in use :::5000
```

**Solution:**
- Kill the process using the port
- Or change PORT in server/.env

### "npm install fails"
```
Error: ENOENT: no such file or directory
```

**Solution:**
- Make sure you're in the correct directory
- Try: `npm install --legacy-peer-deps`

### "Frontend blank/not loading"
```
Error: Unable to reach http://localhost:5000
```

**Solution:**
- Verify backend is running on correct port
- Check CORS_ORIGIN in server/.env is correct
- Restart both servers

---

## 🔍 Verify Everything Works

**Test Backend:**
```powershell
curl http://localhost:5000/health
# Should return: {"status":"ok"}
```

**Test API Endpoint:**
```powershell
# Get a token first by logging in on website
# Then use DevTools Network tab to see API calls
```

**Test Database:**
```powershell
mysql -u root -p
SELECT * FROM cyberspace_identity.users;
EXIT;
```

---

## 📊 Dashboard Features to Try

1. **Register Account**
   - See password strength meter
   - See registration validation

2. **View Dashboard**
   - Risk score displays
   - Chart shows platform distribution
   - Recommendations show

3. **Add Platforms**
   - Go to Accounts page
   - Click "Add Account"
   - Select platform
   - Add multiple accounts with same email

4. **Watch Risk Score**
   - Return to dashboard
   - Risk score updates
   - Exposure score increases

5. **Check Security**
   - Click Security page
   - View all monitoring features
   - Check device history
   - View activity timeline

6. **Edit Profile**
   - Click Profile page
   - Change name/phone
   - Verify changes saved

---

## 🎬 Live Demo Walk-Through

**For showing to examiners:**

1. **Show Login** (10 seconds)
   - Navigate to http://localhost:5173
   - Show login page

2. **Register** (20 seconds)
   - Click "Register"
   - Fill form
   - Show password strength meter
   - Submit

3. **Show Dashboard** (30 seconds)
   - Explain risk score
   - Explain data exposure
   - Show platform chart
   - Point out recommendations

4. **Add Accounts** (20 seconds)
   - Go to Accounts
   - Click Add
   - Add Instagram with email X
   - Add Twitter with email X
   - Show risk increased (same email on 2 platforms)

5. **Show Security Monitoring** (20 seconds)
   - Go to Security
   - Show risk metrics
   - Show device history
   - Show activity logs
   - Explain breach simulation

**Total Demo Time:** ~2 minutes

---

## ✅ Success Indicators

When you see all of these, your system is fully working:

- ✅ Browser loads http://localhost:5173
- ✅ Can register account
- ✅ Can login
- ✅ Dashboard shows risk score
- ✅ Can add platform accounts
- ✅ Risk score updates
- ✅ Can edit profile
- ✅ Can logout
- ✅ Logging back in works
- ✅ Data persists
- ✅ No console errors
- ✅ API responds to requests

---

## 💡 Pro Tips

1. **Keep terminals open** while working
2. **Use DevTools** (F12) to see API calls
3. **Check Application tab** to view localStorage token
4. **Check Console** for any error messages
5. **Reload page** (F5) if things look weird

---

## 🎓 Next Phase: Viva Preparation

Once everything is running:

1. **Read** [docs/VIVA-NOTES.md](docs/VIVA-NOTES.md) (20 minutes)
2. **Understand** the risk algorithm
3. **Practice** the demo script
4. **Review** System Architecture
5. **Prepare** confidence in your answers

---

## 🚀 Deployment (Optional)

When you're ready to deploy:

1. **Push to GitHub**
   ```powershell
   git add .
   git commit -m "Initial commit"
   git push
   ```

2. **Deploy frontend to Vercel**
   - Go to vercel.com
   - Connect GitHub repo
   - Deploy (1 click)

3. **Deploy backend to Railway**
   - Go to railway.app
   - Connect GitHub repo
   - Deploy (automatic)

4. **Share URLs** with examiners

---

## 📞 Quick Help

| Problem | Solution |
|---------|----------|
| Ports already in use | Kill processes or change ports |
| DB connection fails | Start MySQL service |
| npm install fails | Use `npm install --legacy-peer-deps` |
| CORS errors | Check CORS_ORIGIN in .env |
| Token expired | Clear localStorage |
| Frontend not loading | Verify backend running |
| API not responding | Check backend console for errors |

---

## 🎉 You're Ready!

Your complete, production-ready application is now running locally!

**What you have:**
- ✅ Full-stack application
- ✅ Working database
- ✅ All features operational
- ✅ Complete documentation
- ✅ Interview-ready project

**Next:** Read VIVA-NOTES.md and prepare your presentation!

---

## 🙌 Congratulations!

You've successfully:
- Built a full-stack application
- Implemented security best practices
- Created comprehensive documentation
- Set up a production-ready system
- Prepared for your viva

**Now go impress your examiners!** 🎓

---

*Date: April 16, 2026*  
*Project: Cyberspace Identity Management System*  
*Status: ✅ RUNNING*
