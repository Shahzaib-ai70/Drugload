@echo off
echo ========================================
echo DrugLoad WhatsApp Calling System
echo PRODUCTION MODE
echo ========================================
echo.

REM Check if PM2 is installed
where pm2 >nul 2>&1
if %ERRORLEVEL% NEQ 0 (
    echo PM2 is not installed. Installing...
    npm install -g pm2
    if %ERRORLEVEL% NEQ 0 (
        echo Failed to install PM2. Using node directly...
        goto :use_node
    )
)

echo Starting with PM2 (Production Manager)...
pm2 start ecosystem.config.js
pm2 save
pm2 startup

echo.
echo ========================================
echo Server started with PM2!
echo.
echo Useful commands:
echo   pm2 status       - Check server status
echo   pm2 logs         - View logs
echo   pm2 restart all  - Restart server
echo   pm2 stop all     - Stop server
echo ========================================
pause
goto :end

:use_node
echo Starting with Node.js directly...
cd backend
node server.js
goto :end

:end

