# Polymarket Trading Bot

## 🚀 Quick Start (Windows & Mac)

An automated trading bot for Polymarket's 15-minute crypto prediction markets. The bot uses **real-time Binance price data** to calculate fair probabilities and find value opportunities on Polymarket.

### 🎯 Trading Strategy

The bot uses **momentum-based fair value trading**:
1. **Calculates fair probability** from Binance crypto price momentum (BTC, ETH, SOL, XRP)
2. **Compares to Polymarket prices** to find mispriced markets (edge > 20%)
3. **Enters positions** using Kelly Criterion sizing when edge is significant
4. **Exits positions** when:
   - Profit target hit (default 5%)
   - Stop loss triggered (default 10%)
   - Fair value converges (edge disappears)
   - Momentum reverses
   - Price reaches extreme (>95¢)
   - Market closing soon

This is similar to how successful Polymarket traders identify value using external data sources.

### ⚠️ Important: Current Status

**Paper Trading Mode is READY** ✅
- Uses REAL market data from Binance and Polymarket
- Simulates trades with virtual money
- Perfect for testing strategies risk-free
- All features work: entry signals, Kelly sizing, exit logic

**Live Trading is NOT YET IMPLEMENTED** ⚠️
- Wallet connection needs to be set up
- Polymarket CLOB API integration pending
- See "Wallet Connection" section below

---

## 📋 Prerequisites

### Windows

1. **Node.js** (version 20 or higher)
   - Download from: https://nodejs.org/
   - Choose the "LTS" version
   - During installation, check "Add to PATH"

2. **Git** (optional, for downloading updates)
   - Download from: https://git-scm.com/download/win

### Mac

1. **Node.js** (version 20 or higher)
   - Download from: https://nodejs.org/
   - Choose the "LTS" version
   - Or install via Homebrew: `brew install node@20`

2. **Git** (usually pre-installed)
   - Check by running: `git --version`
   - If not installed: `brew install git`

### Optional: VPN

If you're in a restricted region:
- Turn on your VPN BEFORE running the bot
- The bot works fine with VPN - it just makes standard HTTP requests

---

## 💻 Installation

### Windows

```bash
# Step 1: Extract the bot to a folder (e.g., C:\PolymarketBot)

# Step 2: Open Command Prompt or PowerShell and navigate to the folder
cd C:\PolymarketBot

# Step 3: Install dependencies (takes 2-3 minutes)
npm install

# Step 4: Start the bot
npm run dev

# Step 5: Open your browser to http://localhost:5000
```

### Mac

```bash
# Step 1: Extract the bot to a folder (e.g., ~/PolymarketBot)

# Step 2: Open Terminal and navigate to the folder
cd ~/PolymarketBot

# Step 3: Install dependencies (takes 2-3 minutes)
npm install

# Step 4: Start the bot
npm run dev

# Step 5: Open your browser to http://localhost:5000
```

### Starting the Bot Later

Once installed, you just need:

**Windows**: Double-click `start.bat`
**Mac/Linux**: Run `npm run dev` in Terminal

---

## 🎯 Using the Bot

### Paper Trading Mode (RECOMMENDED)

1. **Open the web interface** at http://localhost:5000
2. The bot starts in **PAPER mode** by default (virtual money, real data)
3. Click **"Start"** to begin trading
4. Watch the bot:
   - Discover 15-minute crypto markets from Polymarket
   - Analyze price momentum from Binance
   - Calculate fair probabilities and find value
   - Simulate trades automatically using Kelly Criterion

### Strategy Settings (Customizable)

**Position Sizing**
- **Position Size**: Max % of balance per trade (default: 10%)
- Bot uses Kelly Criterion but caps at this limit

**Entry Criteria** (New!)
- **Min Edge**: Minimum value advantage to enter (default: 20%)
- **Min Confidence**: Minimum fair probability to enter (default: 65%)
- **Momentum Window**: Time window for price analysis (default: 5 minutes)

**Exit Criteria**
- **Profit Target**: Auto-sell when position reaches this profit % (default: 5%)
- **Stop Loss**: Auto-sell to limit losses (default: 10%)
- **Fair Value Exit**: Sells when edge disappears (price converges)
- **Momentum Reversal**: Exits if trend reverses strongly
- **Extreme Price Exit**: Sells if price hits >95¢

**Market Selection**
- **Time Window**: 15m, 1h, or 4h markets (default: 15m - most volatile)
- **Enabled Cryptos**: BTC, ETH, SOL, XRP (choose which to trade)
- **Max Positions**: Maximum simultaneous trades (default: 5)

### Bot Controls

- **Start**: Begin trading with current settings
- **Stop**: Immediately stop opening new positions
- **Graceful Shutdown**: Stop new positions, close existing ones optimally

### Understanding the Dashboard

**Performance Metrics**
- Total P&L: Cumulative profit/loss
- Win Rate: % of profitable trades
- Active Positions: Currently open trades
- Total Trades: All executed trades

**Price Feeds**
- Real-time crypto prices from Binance
- 1-minute and 5-minute momentum indicators
- Updates every few seconds

**Positions Table**
- Entry price vs current price
- Shares owned
- Current P&L and percentage return
- Market end time

**Markets**
- Available Polymarket 15-minute markets
- YES and NO prices
- Trading opportunity signals

---

## 💡 How It Works

### Entry Logic

1. Bot monitors Binance for crypto price momentum
2. Calculates fair probability using sigmoid function
3. Compares to Polymarket market prices
4. If edge > 20% AND confidence > 65%:
   - Buys YES if fair prob > market price (crypto going up)
   - Buys NO if fair prob < market price (crypto going down)
5. Uses Kelly Criterion for position sizing (capped at max %)

**Example**:
```
BTC momentum: +2.5% in last 5 minutes
Fair probability: 72% (calculated from momentum)
Polymarket YES price: 45¢
Edge: 72% - 45% = 27% ✅ (above 20% minimum)
Action: BUY YES using Kelly sizing
```

### Exit Logic

The bot actively manages positions and exits when:

1. **Profit Target**: Position hits +5% gain → SELL
2. **Stop Loss**: Position hits -10% loss → SELL
3. **Fair Value Convergence**: Edge drops below 5% and profitable → SELL
4. **Momentum Reversal**: Trend reverses >1% opposite direction → SELL
5. **Extreme Price**: Market price >95¢ (almost certain) → SELL
6. **Market Ending**: Less than 1 minute until resolution → SELL

This active strategy captures profits in volatile 15-minute markets.

---

## 🔒 Safety & Security

### Paper Trading
- Uses virtual money ($60 starting balance)
- No real trades executed
- Perfect for testing strategies
- No risk whatsoever
- **Settings persist between sessions**

### Live Trading (When Implemented)
- **Start with small amounts** to test
- **Use stop losses** to limit risk
- **Monitor actively** - don't leave unattended
- **Withdraw profits regularly**
- **Never invest more than you can afford to lose**

---

## 🔌 Wallet Connection (For Live Trading - NOT YET ACTIVE)

### Current Status: Paper Trading Only

The bot currently uses **paper trading only**. To enable live trading with real money, you'll need:

1. **Polymarket Wallet Setup**
   - Create a Polymarket account
   - Set up a crypto wallet (MetaMask recommended)
   - Fund your wallet with USDC

2. **API Integration** (Coming Soon)
   - Polymarket CLOB API key
   - Private key for signing transactions
   - Environment variables setup

### How to Add Live Trading (For Developers)

Copy `.env.example` to `.env` and fill in:

```env
# Polymarket Configuration
POLYMARKET_PRIVATE_KEY=your_private_key_here
POLYMARKET_FUNDER_ADDRESS=your_wallet_address_here
POLYMARKET_SIGNATURE_TYPE=1
```

**⚠️ SECURITY WARNING**
- NEVER share your private keys
- NEVER commit .env file to Git
- Start with small amounts
- Use paper mode first!

---

## 🛠️ Troubleshooting

### "Disconnected" in Web Interface

**Problem**: The web interface shows "Disconnected"

**Solutions**:
1. Make sure the bot is running (check terminal for "serving on port 5000")
2. Refresh the browser (Ctrl/Cmd + F5)
3. Check if another program is using port 5000
4. Restart the bot

### Markets Don't Load

**Problem**: "No markets available" message

**Solutions**:
1. Check the terminal - you should see "Found X markets"
2. 15-minute markets may only be available at certain times
3. Try switching to 1h markets in settings
4. Refresh after 30 seconds

### "npm: command not found" (Mac/Linux)

**Problem**: Terminal doesn't recognize `npm`

**Solution**:
1. Install Node.js from https://nodejs.org/
2. Or use Homebrew: `brew install node@20`
3. Close and reopen Terminal

### Bot Crashes on Startup

**Problem**: Bot stops immediately with errors

**Solutions**:
1. Delete `node_modules` folder
2. Run `npm install` again
3. Make sure you have Node.js 20+: `node --version`
4. Check terminal for specific error messages

### Configuration Not Saving

**Problem**: Settings reset when restarting bot

**Solution**:
- Your browser may have localStorage disabled
- Check browser settings and enable local storage
- Try a different browser (Chrome recommended)

---

## 📊 Data Sources

- **Price Data**: Real-time from Binance WebSocket (live crypto prices)
- **Markets**: Real markets from Polymarket Gamma API
- **Trades**: Simulated in paper mode, real execution when live trading enabled

---

## 📁 Project Structure

```
PolymarketBot/
├── client/              # Frontend (React web interface)
│   └── src/
│       ├── pages/       # Dashboard page
│       ├── components/  # UI components
│       └── hooks/       # WebSocket and React hooks
├── server/              # Backend (Express API)
│   ├── index.ts         # Main server file
│   ├── routes.ts        # API endpoints
│   ├── trading-bot.ts   # Trading logic with Kelly Criterion
│   ├── binance-client.ts # Binance price feed
│   └── polymarket-client.ts # Polymarket integration
├── shared/              # Shared types/schemas
├── package.json         # Dependencies
├── .env.example         # Environment variable template
└── README.md           # This file
```

---

## 🆘 Getting Help

If you're stuck:

1. Check this README for troubleshooting
2. Look at the terminal for error messages
3. Check the browser console (F12) for frontend errors
4. Make sure all prerequisites are installed correctly
5. Try paper mode first before live trading

---

## ⚖️ Legal Disclaimer

- This bot is for **educational purposes**
- Trading involves **substantial risk**
- Past performance does **not** guarantee future results
- You are responsible for compliance with local laws
- The developers are **not** responsible for any losses
- Start with paper mode and small amounts

---

## 🎉 You're Ready!

### Quick Checklist

✅ Install Node.js (version 20+)  
✅ Extract the bot  
✅ Run `npm install`  
✅ Run `npm run dev`  
✅ Open http://localhost:5000  
✅ Start in **Paper Mode** to test  
✅ Customize settings for your strategy  
✅ Watch the bot find value and trade!

**Good luck and trade responsibly!** 🚀

---

## 📈 Strategy Tips

1. **Start Conservative**: Use paper mode for at least a week
2. **Adjust Edge**: Higher min edge (30%+) = fewer but better trades
3. **Monitor Momentum**: 5-minute window works well for 15min markets
4. **Position Sizing**: Start with 5-10% max position size
5. **Profit Targets**: 5-10% works well for volatile markets
6. **Stop Losses**: Keep tight (5-10%) on short-timeframe markets
7. **Multiple Cryptos**: Trade all 4 cryptos for diversification
8. **Peak Times**: Most market activity during US trading hours

Remember: The bot finds value by comparing Binance momentum to Polymarket prices. The bigger the divergence, the better the opportunity!
