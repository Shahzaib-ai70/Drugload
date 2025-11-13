@echo off
title DrugLoad WhatsApp - Fix and Start
color 0A
cls

echo ========================================
echo FIXING AND STARTING SERVER
echo ========================================
echo.

REM Stop everything
echo [1/4] Stopping all processes...
taskkill /F /IM node.exe >nul 2>&1
pm2 stop all >nul 2>&1
pm2 delete all >nul 2>&1
timeout /t 2 /nobreak >nul

REM Install PM2 if needed
echo [2/4] Checking PM2...
where pm2 >nul 2>&1
if %ERRORLEVEL% NEQ 0 (
    echo Installing PM2...
    call npm install -g pm2
)

REM Create necessary folders
echo [3/4] Creating folders...
if not exist "logs" mkdir logs
if not exist "config" mkdir config
if not exist "uploads" mkdir uploads

REM Start with PM2
echo [4/4] Starting server with PM2...
cd /d "%~dp0"
pm2 start ecosystem.config.js
pm2 save

echo.
echo ========================================
echo SERVER STARTED!
echo ========================================
echo.
echo Server: http://localhost:3000
echo.
echo Commands:
echo   pm2 status    - Check status
echo   pm2 logs      - View logs
echo   pm2 restart all - Restart
echo.
echo Press any key to view logs...
pause >nul

pm2 logs drugload-whatsapp-calling --lines 50

