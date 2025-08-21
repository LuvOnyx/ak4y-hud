#!/bin/bash

# Ak4y HUD - QBox FiveM Installation Script
# This script automates the installation process for QBox FiveM servers

echo "=========================================="
echo "Ak4y HUD - QBox FiveM Installation Script"
echo "=========================================="

# Check if we're in the right directory
if [ ! -f "fxmanifest.lua" ]; then
    echo "Error: Please run this script from the ak4y-hud resource directory"
    exit 1
fi

# Check if Node.js is installed
if ! command -v node &> /dev/null; then
    echo "Error: Node.js is not installed. Please install Node.js first."
    echo "Visit: https://nodejs.org/"
    exit 1
fi

# Check if npm is installed
if ! command -v npm &> /dev/null; then
    echo "Error: npm is not installed. Please install npm first."
    exit 1
fi

echo "Installing web dependencies..."
cd web

# Install npm dependencies
if npm install; then
    echo "✓ Web dependencies installed successfully"
else
    echo "✗ Failed to install web dependencies"
    exit 1
fi

# Build the web application
echo "Building web application..."
if npm run build; then
    echo "✓ Web application built successfully"
else
    echo "✗ Failed to build web application"
    exit 1
fi

cd ..

echo ""
echo "=========================================="
echo "Installation completed successfully!"
echo "=========================================="
echo ""
echo "Next steps:"
echo "1. Add 'ensure ak4y-hud' to your server.cfg"
echo "2. Ensure the following resources are started before ak4y-hud:"
echo "   - qb-core"
echo "   - ox_inventory"
echo "3. Configure the resource by editing Config.lua"
echo "4. Restart your server"
echo ""
echo "For more information, see README.md"
echo "=========================================="