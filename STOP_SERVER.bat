@echo off
title Stop DrugLoad WhatsApp Calling System
color 0C

echo ========================================
echo Stopping DrugLoad WhatsApp Calling System
echo ========================================
echo.

REM Stop PM2 if running
where pm2 >nul 2>&1
if %ERRORLEVEL% EQU 0 (
    echo [INFO] Stopping PM2 processes...
    pm2 stop all
    pm2 delete all
    echo [INFO] PM2 processes stopped.
)

REM Stop all Node processes
echo [INFO] Stopping all Node.js processes...
taskkill /F /IM node.exe >nul 2>&1

echo.
echo [SUCCESS] All servers stopped!
echo.
pause

