@echo off
title DrugLoad WhatsApp Calling System
color 0A

echo ========================================
echo DrugLoad WhatsApp Calling System
echo ========================================
echo.

REM Check if Node.js is installed
where node >nul 2>&1
if %ERRORLEVEL% NEQ 0 (
    echo ERROR: Node.js is not installed or not in PATH!
    echo Please install Node.js from https://nodejs.org
    pause
    exit /b 1
)

echo Checking dependencies...
cd /d "%~dp0backend"

if not exist "node_modules" (
    echo Installing dependencies...
    call npm install
    if %ERRORLEVEL% NEQ 0 (
        echo ERROR: Failed to install dependencies!
        pause
        exit /b 1
    )
)

echo.
echo ========================================
echo Starting server on port 3000...
echo ========================================
echo.
echo IMPORTANT: Use http://localhost:3000 (NOT 3001)
echo.
echo Press Ctrl+C to stop the server
echo.

node server.js

if %ERRORLEVEL% NEQ 0 (
    echo.
    echo ERROR: Server failed to start!
    echo Check the error messages above.
    pause
)

