# DrugLoad WhatsApp Calling System - Deployment Guide

## 🚀 Production Deployment

### Prerequisites
- Node.js 14+ installed
- npm installed
- PM2 installed (recommended for production)

### Quick Start (Windows)
1. Double-click `start-production.bat`
2. Server will start on port 3000
3. Open `http://localhost:3000` in browser

### Quick Start (Linux/Mac)
1. Run: `chmod +x start-production.sh`
2. Run: `./start-production.sh`
3. Server will start on port 3000
4. Open `http://localhost:3000` in browser

### Manual Start
```bash
# Install all dependencies
npm run install:all

# Build frontend
npm run build:frontend

# Start server
npm start
```

## 🌐 Deploying to Real Hosting

### Option 1: Using PM2 (Recommended)
```bash
# Install PM2 globally
npm install -g pm2

# Start with PM2
pm2 start ecosystem.config.js

# Save PM2 configuration
pm2 save

# Setup PM2 to start on system boot
pm2 startup
```

### Option 2: Using Node.js Directly
```bash
# Install dependencies
npm run install:all

# Build frontend
npm run build:frontend

# Start server (use nohup or screen for background)
nohup node backend/server.js > server.log 2>&1 &
```

### Option 3: Using Systemd (Linux)
Create `/etc/systemd/system/whatsapp-calling.service`:
```ini
[Unit]
Description=DrugLoad WhatsApp Calling System
After=network.target

[Service]
Type=simple
User=your-user
WorkingDirectory=/path/to/project
ExecStart=/usr/bin/node backend/server.js
Restart=always
RestartSec=10

[Install]
WantedBy=multi-user.target
```

Then:
```bash
sudo systemctl enable whatsapp-calling
sudo systemctl start whatsapp-calling
```

## 🔧 Environment Variables

Create `.env` file in project root:
```env
PORT=3000
NODE_ENV=production
```

## 📁 Important Files
- `ecosystem.config.js` - PM2 configuration
- `start-production.bat` - Windows startup script
- `start-production.sh` - Linux/Mac startup script
- `package.json` - Project configuration

## 🔍 Monitoring

### PM2 Commands
```bash
pm2 status          # Check status
pm2 logs            # View logs
pm2 restart all     # Restart
pm2 stop all        # Stop
pm2 monit           # Monitor
```

### Check Server
```bash
curl http://localhost:3000/api/status
```

## ⚠️ Important Notes

1. **Port Configuration**: Server runs on port 3000 by default
2. **Frontend**: Built and served from `frontend/build` folder
3. **Logs**: Check `logs/` directory for application logs
4. **PM2 Logs**: Check PM2 logs with `pm2 logs`

## 🛠️ Troubleshooting

### Server won't start
- Check if port 3000 is available
- Check Node.js version: `node --version`
- Check logs in `logs/` directory

### Frontend not loading
- Rebuild frontend: `npm run build:frontend`
- Check if `frontend/build` folder exists
- Check browser console for errors

### PM2 issues
- Reinstall PM2: `npm install -g pm2`
- Check PM2 status: `pm2 status`
- View PM2 logs: `pm2 logs`

