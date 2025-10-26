#!/bin/bash

echo "================================================"
echo "  Polymarket Trading Bot - Mac/Linux Launcher"
echo "================================================"
echo ""

# Check if Node.js is installed
if ! command -v node &> /dev/null; then
    echo "ERROR: Node.js is not installed!"
    echo ""
    echo "Please install Node.js from: https://nodejs.org/"
    echo "Or use Homebrew: brew install node@20"
    echo ""
    exit 1
fi

# Display Node.js version
echo "Node.js version:"
node --version
echo ""

# Check if node_modules exists
if [ ! -d "node_modules" ]; then
    echo "Installing dependencies... This may take a few minutes."
    echo ""
    npm install
    if [ $? -ne 0 ]; then
        echo ""
        echo "ERROR: Failed to install dependencies!"
        echo "Please check your internet connection and try again."
        echo ""
        exit 1
    fi
    echo ""
    echo "Dependencies installed successfully!"
    echo ""
fi

# Start the bot
echo "================================================"
echo "  Starting the Polymarket Trading Bot..."
echo "================================================"
echo ""
echo "The bot will start on: http://localhost:5000"
echo ""
echo "When you see 'serving on port 5000', open your browser to:"
echo "  http://localhost:5000"
echo ""
echo "To stop the bot, press Ctrl+C in this terminal."
echo ""
echo "================================================"
echo ""

npm run dev
