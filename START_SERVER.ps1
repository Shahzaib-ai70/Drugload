Write-Host "========================================" -ForegroundColor Cyan
Write-Host "DrugLoad WhatsApp Calling System" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "Starting server..." -ForegroundColor Yellow
Write-Host ""

$scriptPath = Split-Path -Parent $MyInvocation.MyCommand.Path
Set-Location "$scriptPath\backend"

Write-Host "Backend will start on: http://localhost:3000" -ForegroundColor Green
Write-Host "Frontend will be available at the same address" -ForegroundColor Green
Write-Host ""
Write-Host "Press Ctrl+C to stop the server" -ForegroundColor Yellow
Write-Host ""

node server.js

