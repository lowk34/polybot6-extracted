# Windows Quick Start Guide

## 🚀 Super Simple 3-Step Setup

### Step 1: Install Node.js
1. Go to https://nodejs.org/
2. Download the **LTS version** (left button)
3. Run the installer
4. **Important**: Check the box that says "Add to PATH"
5. Click "Next" until it's done

### Step 2: Extract and Start
1. Extract the ZIP file to a folder (like `C:\PolymarketBot`)
2. **Double-click** `start.bat` in the folder
3. Wait for it to say "serving on port 5000"

### Step 3: Open Browser
1. Open your browser (Chrome, Edge, Firefox)
2. Go to: **http://localhost:5000**
3. Done! You should see the trading dashboard

---

## ⚠️ VPN Users (Dubai, etc.)

**Just turn on your VPN before Step 2!** That's it. The bot will work normally.

---

## 🎯 Quick Test

1. Open http://localhost:5000
2. You should see "Live Prices" showing BTC, ETH, SOL prices
3. Click the **"Start"** button to test paper trading
4. Watch it work with fake money (no risk!)

---

## 🔧 Common Problems & Fixes

### "npm: command not found" or "node: command not found"
**Fix**: Node.js not installed properly
1. Uninstall Node.js from Windows Settings
2. Download again from https://nodejs.org/
3. Make sure to check "Add to PATH" during install
4. Close and reopen Command Prompt

### Page shows "Disconnected"
**Fix**: Server not running
1. Make sure the black Command Prompt window is still open
2. Look for the message "serving on port 5000"
3. If you closed it by accident, double-click `start.bat` again

### "Cannot find module" errors
**Fix**: Dependencies not installed
1. Open Command Prompt in the bot folder
2. Run: `npm install`
3. Wait for it to finish
4. Run: `npm run dev`

### Port 5000 already in use
**Fix**: Another program is using port 5000
1. Close any other programs that might use port 5000
2. Or open `server/index.ts` in Notepad
3. Change `5000` to `3000` (line 63)
4. Then use http://localhost:3000 instead

### Markets don't show up
**Fix**: Wait 30 seconds after starting, then refresh the page

---

## 📱 For Complete Beginners

**What is Node.js?**
- It's like a "runner" for JavaScript code
- The bot is written in JavaScript/TypeScript
- Node.js makes it run on your computer

**What is npm?**
- Stands for "Node Package Manager"
- Automatically downloads all the code libraries the bot needs
- You don't need to download anything manually

**What is localhost:5000?**
- "localhost" = your own computer
- "5000" = the port number (like a door number)
- It's how your browser talks to the bot

**What is Paper Trading?**
- Uses REAL market data (actual prices from Binance)
- Uses FAKE money (no risk at all)
- Perfect for testing and learning
- You can see how the bot works without losing real money

---

## ✅ You're Done!

If you see the dashboard with live prices, **you're all set!**

The bot is now:
- ✅ Running on your computer
- ✅ Getting real crypto prices from Binance
- ✅ Ready to paper trade (fake money)
- ✅ Safe to test and experiment with

**Next**: Read the main README.md for how to configure the bot settings!
