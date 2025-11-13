@echo off
title DrugLoad WhatsApp Calling System - Status Check
color 0B

echo ========================================
echo DrugLoad WhatsApp Calling System
echo STATUS CHECK
echo ========================================
echo.

REM Check PM2 status
where pm2 >nul 2>&1
if %ERRORLEVEL% EQU 0 (
    echo [PM2 Status]
    pm2 status
    echo.
    echo [PM2 Logs - Last 20 lines]
    pm2 logs drugload-whatsapp-calling --lines 20 --nostream
    echo.
)

REM Check if server is responding
echo [Server Response Test]
curl -s http://localhost:3000/api/status >nul 2>&1
if %ERRORLEVEL% EQU 0 (
    echo [SUCCESS] Server is responding on port 3000
) else (
    echo [ERROR] Server is NOT responding on port 3000
)

echo.
echo [Port Status]
netstat -ano | findstr ":3000" | findstr "LISTENING"
if %ERRORLEVEL% EQU 0 (
    echo [INFO] Port 3000 is in use
) else (
    echo [WARNING] Port 3000 is not in use
)

echo.
pause

