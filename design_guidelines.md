# Design Guidelines: Polymarket Crypto Trading Bot

## Design Approach
**Design System Approach with Trading Platform Inspiration**

Drawing from modern trading platforms (Binance, TradingView, Robinhood) combined with Material Design principles for data-dense applications. The focus is on clarity, real-time data visibility, and quick action accessibility.

**Justification:** This is a utility-focused trading application requiring information density, real-time updates, and functional reliability over aesthetic flourish.

**Key Design Principles:**
- Data clarity above all - every metric must be instantly scannable
- Status indication through color coding (green profits, red losses, neutral pending)
- Minimal cognitive load - traders need to make fast decisions
- Dark mode optimized for extended screen time

## Core Design Elements

### A. Color Palette

**Dark Mode (Primary):**
- Background: 220 15% 8% (deep slate, reduces eye strain)
- Surface: 220 15% 12% (card backgrounds, elevated elements)
- Surface Elevated: 220 15% 16% (modals, dropdowns)
- Border: 220 10% 25% (subtle dividers)

**Trading Status Colors:**
- Profit Green: 142 76% 36% (success states, positive P&L)
- Loss Red: 0 72% 51% (danger states, negative P&L)
- Pending Yellow: 45 93% 47% (warning, active positions)
- Neutral Blue: 217 91% 60% (informational, neutral actions)

**Text:**
- Primary: 220 15% 95% (main content)
- Secondary: 220 10% 65% (labels, supporting text)
- Tertiary: 220 8% 45% (disabled, less important info)

### B. Typography

**Font Family:**
- Primary: 'Inter' (clarity at small sizes, excellent for data tables)
- Monospace: 'JetBrains Mono' (for prices, P&L, numerical data)

**Type Scale:**
- Headers: text-2xl font-semibold (Dashboard sections)
- Subheaders: text-lg font-medium (Card titles)
- Body: text-sm font-normal (General content)
- Data: text-sm font-mono (Prices, percentages, P&L)
- Captions: text-xs font-normal (Timestamps, metadata)

### C. Layout System

**Spacing Primitives:** Use Tailwind units of 2, 4, 6, and 8 (p-2, gap-4, m-6, h-8)

**Grid Structure:**
- Main dashboard: 12-column grid
- Left sidebar (3 cols): Trading controls, mode selector
- Center area (6 cols): Active markets, positions table
- Right sidebar (3 cols): Performance metrics, recent trades

**Component Spacing:**
- Section padding: p-6
- Card padding: p-4
- Element gaps: gap-4 (between related items), gap-6 (between sections)
- Button groups: gap-2

### D. Component Library

**Navigation & Controls:**
- Top Bar: Mode indicator (Paper/Live), balance display, graceful shutdown button
- Control Panel Card: Start/Stop toggle, position size slider, strategy selector
- Status Pills: Small rounded badges showing "Active", "Shutdown Mode", "Paper Trading"

**Data Display:**
- Market Cards: Compact cards showing crypto pair, current price, momentum indicator, action buttons
- Positions Table: Sortable table with columns: Market, Entry Price, Current Price, P&L, Time, Actions
- Performance Dashboard: Large stat cards showing Total P&L, Win Rate, Active Positions, 24h Volume
- Price Charts: Minimal line charts showing 1-5 minute momentum windows

**Forms & Inputs:**
- Number inputs with +/- steppers for position sizing
- Toggle switches for Paper/Live mode (with clear visual distinction)
- Sliders for configurable parameters (momentum threshold, max concurrent trades)

**Overlays:**
- Confirmation Modals: For mode switching (Paper to Live requires confirmation)
- Trade Details Drawer: Slides from right showing full position details and exit options

### E. Interaction & Feedback

**Real-time Updates:**
- Live price updates: Smooth number transitions, highlight changes with brief color flash
- Position P&L: Updates every second, green/red based on profit/loss
- New market detection: Slide-in notification when new 15-min market discovered

**Button States:**
- Primary action (Buy/Sell): Solid colored backgrounds, clear labels
- Danger action (Shutdown, Stop): Red background with warning icon
- Neutral actions: Outline style with hover state

**Status Indicators:**
- Connection status: Small dot indicator (green = connected to Binance, red = disconnected)
- Bot status: Larger pill showing "Running", "Stopped", "Graceful Shutdown"
- Market status: Countdown timer showing time remaining in 15-min window

## Critical Implementation Notes

- **All numerical data uses monospace font** for alignment and scannability
- **Real-time updates never disrupt user interaction** (no sudden layout shifts)
- **Color coding is consistent**: Green = profit/up, Red = loss/down, Yellow = pending/warning
- **Tables are sticky-header** for scrolling through many positions
- **Responsive**: Collapses to single-column on mobile with slide-out sidebars
- **No hero images** - this is a functional dashboard, not marketing
- **Minimal animations** - only micro-interactions for state changes (button clicks, updates)