@echo off
title DrugLoad WhatsApp - ALWAYS USE THIS
color 0A
cls

echo ========================================
echo DrugLoad WhatsApp Calling System
echo ALWAYS USE THIS FILE TO START
echo ========================================
echo.

REM Kill everything first
echo [Step 1] Stopping all processes...
taskkill /F /IM node.exe >nul 2>&1
pm2 stop all >nul 2>&1
pm2 delete all >nul 2>&1
timeout /t 2 /nobreak >nul

REM Ensure PM2 is installed
echo [Step 2] Ensuring PM2 is installed...
where pm2 >nul 2>&1
if %ERRORLEVEL% NEQ 0 (
    echo Installing PM2...
    call npm install -g pm2
)

REM Create folders
echo [Step 3] Creating necessary folders...
cd /d "%~dp0"
if not exist "logs" mkdir logs
if not exist "config" mkdir config
if not exist "uploads" mkdir uploads

REM Start with PM2
echo [Step 4] Starting server with PM2...
pm2 start ecosystem.config.js
pm2 save

echo.
echo ========================================
echo ✅ SERVER STARTED!
echo ========================================
echo.
echo Server URL: http://localhost:3000
echo.
echo PM2 will keep it running even if it crashes!
echo.
echo Press any key to view status...
pause >nul

pm2 status
echo.
echo Press any key to view logs (or close window)...
pause >nul
pm2 logs drugload-whatsapp-calling --lines 20

