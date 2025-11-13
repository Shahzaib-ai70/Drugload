#!/bin/bash

echo "========================================"
echo "DrugLoad WhatsApp Calling System"
echo "PRODUCTION MODE"
echo "========================================"
echo ""

# Check if PM2 is installed
if ! command -v pm2 &> /dev/null; then
    echo "PM2 is not installed. Installing..."
    npm install -g pm2
    if [ $? -ne 0 ]; then
        echo "Failed to install PM2. Using node directly..."
        cd backend
        node server.js
        exit
    fi
fi

echo "Starting with PM2 (Production Manager)..."
pm2 start ecosystem.config.js
pm2 save
pm2 startup

echo ""
echo "========================================"
echo "Server started with PM2!"
echo ""
echo "Useful commands:"
echo "  pm2 status       - Check server status"
echo "  pm2 logs         - View logs"
echo "  pm2 restart all  - Restart server"
echo "  pm2 stop all     - Stop server"
echo "========================================"

