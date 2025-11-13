@echo off
echo ========================================
echo Building and Starting DrugLoad System
echo ========================================
echo.

cd /d "%~dp0frontend"
echo Building React frontend for production...
call npm run build

if %ERRORLEVEL% NEQ 0 (
    echo.
    echo Build failed! Check errors above.
    pause
    exit /b 1
)

echo.
echo Build successful!
echo.
echo Starting server...
echo.

cd /d "%~dp0backend"
echo.
echo Server starting on: http://localhost:3000
echo Open this URL in your browser!
echo.
echo Press Ctrl+C to stop
echo.

node server.js

pause

