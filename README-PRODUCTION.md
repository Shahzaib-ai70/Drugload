# 🚀 Quick Start Guide - Production Ready

## ⚠️ IMPORTANT: Use Port 3000, NOT 3001!

The server runs on **port 3000**. Always use:
- ✅ `http://localhost:3000` 
- ❌ `http://localhost:3001` (won't work)

## 🎯 Quick Start (3 Steps)

### Step 1: Install PM2 (One-time setup)
```bash
npm install -g pm2
```

### Step 2: Start Server
**Windows:** Double-click `start-production.bat`  
**Linux/Mac:** Run `./start-production.sh`

### Step 3: Open Browser
Go to: `http://localhost:3000`

## 📦 For Real Hosting

### Option A: PM2 (Recommended - Auto-restart)
```bash
pm2 start ecosystem.config.js
pm2 save
pm2 startup
```

### Option B: Node.js Direct
```bash
npm start
```

### Option C: Systemd (Linux)
See `DEPLOYMENT.md` for systemd setup

## 🔧 Commands

```bash
# Check server status
pm2 status

# View logs
pm2 logs

# Restart server
pm2 restart all

# Stop server
pm2 stop all
```

## ✅ What's Fixed

1. ✅ **Auto-restart** - Server restarts if it crashes
2. ✅ **Process management** - PM2 keeps it running
3. ✅ **Production config** - Optimized for hosting
4. ✅ **Logging** - All logs saved to files
5. ✅ **Port configuration** - Uses environment variables

## 🆘 Troubleshooting

**Server not starting?**
- Check port 3000 is free
- Check `logs/` folder for errors
- Run `pm2 logs` to see what's wrong

**Frontend not loading?**
- Rebuild: `npm run build:frontend`
- Check `frontend/build` folder exists

**Still having issues?**
- Check `DEPLOYMENT.md` for detailed guide
- Check server logs in `logs/` directory

