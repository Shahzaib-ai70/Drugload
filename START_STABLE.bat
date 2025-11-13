@echo off
title DrugLoad WhatsApp Calling System - Stable Host
color 0A
cls

echo ========================================
echo DrugLoad WhatsApp Calling System
echo STABLE LOCAL HOSTING
echo ========================================
echo.

REM Check Node.js
where node >nul 2>&1
if %ERRORLEVEL% NEQ 0 (
    echo [ERROR] Node.js not found!
    echo Please install Node.js from https://nodejs.org
    pause
    exit /b 1
)

REM Check if PM2 is installed
where pm2 >nul 2>&1
if %ERRORLEVEL% NEQ 0 (
    echo [INFO] PM2 not found. Installing PM2 for stability...
    call npm install -g pm2
    if %ERRORLEVEL% NEQ 0 (
        echo [WARNING] PM2 installation failed. Using Node.js directly...
        goto :use_node
    )
)

echo [INFO] Using PM2 for stable hosting (auto-restart on crash)
echo.

REM Create logs directory
if not exist "logs" mkdir logs

REM Stop any existing instance
echo [INFO] Stopping any existing instances...
pm2 stop drugload-whatsapp-calling 2>nul
pm2 delete drugload-whatsapp-calling 2>nul

REM Start with PM2
echo [INFO] Starting server with PM2...
cd /d "%~dp0"
pm2 start ecosystem.config.js

REM Save PM2 configuration
pm2 save

echo.
echo ========================================
echo SERVER STARTED SUCCESSFULLY!
echo ========================================
echo.
echo Server running on: http://localhost:3000
echo.
echo PM2 Commands:
echo   pm2 status    - Check server status
echo   pm2 logs      - View logs
echo   pm2 restart all - Restart server
echo   pm2 stop all  - Stop server
echo.
echo The server will auto-restart if it crashes!
echo.
echo Press any key to view logs (or close this window)...
pause >nul

pm2 logs drugload-whatsapp-calling
goto :end

:use_node
echo [INFO] Starting with Node.js directly...
cd /d "%~dp0backend"
if not exist "node_modules" (
    echo [INFO] Installing dependencies...
    call npm install
)
echo.
echo [INFO] Starting server...
node server.js
goto :end

:end

