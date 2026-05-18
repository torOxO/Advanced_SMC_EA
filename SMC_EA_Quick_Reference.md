# ADVANCED SMC EA - QUICK REFERENCE CARD

## 🚀 QUICK START PRESETS

### CONSERVATIVE (Recommended for Beginners)
```
Risk: 1.0%
HTF: Daily
LTF: H1
Chart: M15 or H1
RR Ratio: 2.0
Max Trades: 1
Session Filter: ON
Kill Zones: ON
HTF Alignment: REQUIRED
Confluence: 2 factors minimum
```

### MODERATE (Experienced Traders)
```
Risk: 1.5%
HTF: H4
LTF: M30
Chart: M15
RR Ratio: 2.0
Max Trades: 2
Session Filter: ON
Kill Zones: OFF (full session)
HTF Alignment: REQUIRED
Confluence: 2 factors
```

### AGGRESSIVE (High Risk)
```
Risk: 2.0%
HTF: H4
LTF: M15
Chart: M15
RR Ratio: 1.5
Max Trades: 3
Session Filter: OFF
HTF Alignment: OPTIONAL
Confluence: 1 factor
Counter-Trend: ALLOWED
```

---

## 📊 SYMBOL-SPECIFIC SETTINGS

### EURUSD (Recommended Starting Point)
```
Chart Timeframe: M15
HTF: D1
LTF: H1
Min Displacement: 15 pips
Min FVG Size: 10 pips
Max Spread: 2.0 pips
Risk: 1.0%
Sessions: London + NY
```

### GBPUSD (More Volatile)
```
Chart Timeframe: M15
HTF: D1
LTF: H1
Min Displacement: 20 pips
Min FVG Size: 15 pips
Max Spread: 3.0 pips
Risk: 0.75%
Sessions: London + NY
```

### XAUUSD / GOLD (High Volatility)
```
Chart Timeframe: H1
HTF: D1
LTF: H4
Min Displacement: 100 pips
Min FVG Size: 50 pips
Max Spread: 50 points (5.0 pips)
Risk: 0.5%
Min SL: 50 pips
Max SL: 300 pips
Sessions: NY preferred
```

### USDJPY
```
Chart Timeframe: M15
HTF: H4
LTF: M30
Min Displacement: 15 pips
Min FVG Size: 10 pips
Max Spread: 2.0 pips
Risk: 1.0%
Sessions: Asian + London
```

---

## ⚡ CRITICAL PARAMETERS EXPLAINED

### RISK MANAGEMENT
| Parameter | Conservative | Moderate | Aggressive |
|-----------|-------------|----------|------------|
| Risk % | 0.5-1.0% | 1.0-2.0% | 2.0-5.0% |
| Max Trades | 1 | 2-3 | 3-5 |
| Max Daily Loss | 2% | 3% | 5% |
| RR Ratio | 2.0+ | 1.5-2.0 | 1.2-1.5 |

### STRUCTURE DETECTION
| Parameter | Trending Market | Ranging Market |
|-----------|----------------|----------------|
| Swing Period | 15-20 | 25-30 |
| Min Swing Size | 20-30 pips | 40-50 pips |
| Min Displacement | 15-20 pips | 25-30 pips |

### ORDER BLOCKS
| Setting | Value | Notes |
|---------|-------|-------|
| Type | BODY_ONLY | More precise |
| Type | WITH_WICKS | More trades |
| Min Displacement | 15-30 pips | Symbol dependent |
| Validity | 100 bars | Remove old OBs |
| Max Active | 3-5 | Focus on recent |

### FAIR VALUE GAPS
| Setting | Tight | Balanced | Loose |
|---------|-------|----------|-------|
| Min Size (pips) | 5 | 10 | 20 |
| ATR Multiplier | 0.2 | 0.3 | 0.5 |
| Validity | 30 bars | 50 bars | 100 bars |

---

## 🕐 SESSION GUIDE

### LONDON SESSION (08:00-16:00 GMT)
- **Best For:** EURUSD, GBPUSD, EURGBP
- **Volume:** HIGH
- **Characteristics:** Strong trends, clear structure
- **Kill Zone:** 07:00-10:00 GMT (best 3 hours)

### NEW YORK SESSION (13:00-21:00 GMT)
- **Best For:** XAUUSD, USDJPY, US indices
- **Volume:** HIGH
- **Characteristics:** Strong moves, momentum
- **Kill Zone:** 13:30-16:00 GMT
- **Overlap:** 13:00-16:00 GMT (London + NY = highest volume)

### ASIAN SESSION (00:00-08:00 GMT)
- **Best For:** USDJPY, AUDJPY, NZDJPY
- **Volume:** LOW
- **Characteristics:** Range-bound, liquidity grabs
- **Recommendation:** Avoid unless trading Asian pairs

### WEEKEND (Friday 21:00 - Sunday 23:00 GMT)
- **Status:** Market CLOSED
- **Recommendation:** Close all trades before Friday 21:00
- **Risk:** Weekend gap risk

---

## 🎯 ENTRY CHECKLIST (Use This for Every Trade)

### BUY SETUP
- [ ] HTF Bias = BULLISH (HH/HL on Daily/H4)
- [ ] LTF shows BOS upward or bullish CHoCH
- [ ] Price touched Bullish OB or FVG
- [ ] Rejection candle formed (long lower wick)
- [ ] OB + FVG confluence (BEST)
- [ ] Within session/kill zone
- [ ] Spread < max allowed
- [ ] ATR in acceptable range
- [ ] No recent liquidity sweep against bias

### SELL SETUP
- [ ] HTF Bias = BEARISH (LL/LH on Daily/H4)
- [ ] LTF shows BOS downward or bearish CHoCH
- [ ] Price touched Bearish OB or FVG
- [ ] Rejection candle formed (long upper wick)
- [ ] OB + FVG confluence (BEST)
- [ ] Within session/kill zone
- [ ] Spread < max allowed
- [ ] ATR in acceptable range
- [ ] No recent liquidity sweep against bias

---

## 🛠️ TROUBLESHOOTING QUICK FIXES

### EA Not Trading?
1. ✅ Check AutoTrading button (must be GREEN)
2. ✅ Verify smiley face on chart 😊
3. ✅ Check "Experts" tab for errors
4. ✅ Confirm HTF has clear trend (not ranging)
5. ✅ Ensure within allowed session/kill zone
6. ✅ Verify spread < max allowed
7. ✅ Check daily trade limit not reached

### Too Many Losses?
1. 📈 Increase `Min_Confluence_Factors` to 2
2. 📈 Enable `Require_HTF_Alignment`
3. 📈 Enable `Use_Kill_Zones`
4. 📈 Set `Confirmation_Type` to REJECTION
5. 📈 Increase `Min_Rejection_Wick_Ratio` to 0.7
6. 📈 Increase `RR_Ratio` to 2.5 or 3.0

### Trades Closing Too Early?
1. 🔧 Increase `Breakeven_At_RR` (1.0 → 1.5)
2. 🔧 Increase `Trail_Distance_Pips` (20 → 30)
3. 🔧 Disable breakeven temporarily
4. 🔧 Set `Trail_After_RR` higher (1.5 or 2.0)

### No Valid Setups?
1. ⏰ Market may be ranging (wait for trend)
2. ⏰ Check HTF for clear structure
3. ⏰ Lower `Min_Displacement_Pips` slightly
4. ⏰ Increase `OB_Validity_Period`
5. ⏰ Check session filter isn't too restrictive

---

## 📏 STOP LOSS SIZING GUIDE

| Symbol | Min SL | Typical SL | Max SL |
|--------|--------|-----------|--------|
| EURUSD | 15 | 25-35 | 60 |
| GBPUSD | 20 | 30-45 | 80 |
| XAUUSD | 50 | 100-150 | 300 |
| USDJPY | 15 | 25-35 | 60 |
| AUDUSD | 15 | 25-40 | 70 |
| Indices | 50 | 100-200 | 400 |

*All values in pips*

---

## 🎓 SMC CONCEPTS REMINDER

### Order Block (OB)
- **What:** Last opposing candle before strong move
- **Bullish OB:** Red candle before strong up move
- **Bearish OB:** Green candle before strong down move
- **Purpose:** Institutional entry/accumulation zone

### Fair Value Gap (FVG)
- **What:** Price inefficiency (gap) that needs to be filled
- **Bullish FVG:** Gap between candle 1 high and candle 3 low
- **Bearish FVG:** Gap between candle 1 low and candle 3 high
- **Purpose:** Price returns to fill imbalance

### Break of Structure (BOS)
- **Bullish:** Price closes above previous high
- **Bearish:** Price closes below previous low
- **Purpose:** Confirms trend continuation

### Change of Character (CHoCH)
- **What:** First break of market structure in opposite direction
- **Purpose:** Indicates potential trend reversal

### Market Structure
- **Bullish:** Higher Highs (HH) + Higher Lows (HL)
- **Bearish:** Lower Lows (LL) + Lower Highs (LH)
- **Ranging:** No clear HH/HL or LL/LH pattern

---

## 💡 PRO TIPS

### 1. HTF Bias is KING
> Never fight the higher timeframe. Even perfect LTF setups fail against HTF bias.

### 2. Patience Pays
> Wait for full confirmation. FOMO leads to bad entries.

### 3. Confluence > Everything
> OB + FVG + Liquidity sweep = highest probability

### 4. Kill Zones Matter
> 80% of moves happen in 20% of the time (kill zones)

### 5. Risk Management First
> Even a 70% win rate loses money with bad risk management

### 6. Less is More
> 2-3 perfect setups per week > 20 mediocre trades

### 7. Backtest, Demo, Live
> This order. No exceptions.

### 8. Journal Everything
> What gets measured gets managed

---

## 📊 PERFORMANCE EXPECTATIONS

### Realistic Win Rates
- **Conservative Settings:** 55-65%
- **Moderate Settings:** 50-60%
- **Aggressive Settings:** 45-55%

### Typical Monthly Performance
- **Good Month:** +5% to +15%
- **Average Month:** +2% to +5%
- **Bad Month:** -2% to -5%
- **Max Drawdown:** 10-20%

### Trade Frequency
- **Conservative:** 2-5 trades/week
- **Moderate:** 5-10 trades/week
- **Aggressive:** 10-20 trades/week

*Note: Depends heavily on symbols traded and market conditions*

---

## ⚠️ COMMON MISTAKES TO AVOID

1. ❌ Over-optimizing parameters
2. ❌ Trading every signal (low quality setups)
3. ❌ Ignoring HTF bias
4. ❌ Risking >2% per trade
5. ❌ Not using stop losses
6. ❌ Running EA on VPS without monitoring
7. ❌ Switching settings constantly
8. ❌ Trading during major news without caution
9. ❌ Using EA on untested symbols
10. ❌ Expecting to get rich quick

---

## 🎯 OPTIMIZATION CHECKLIST

Before optimizing in Strategy Tester:

1. [ ] Use at least 6-12 months of data
2. [ ] Use real tick data (not open prices only)
3. [ ] Optimize max 2-3 parameters at once
4. [ ] Avoid over-fitting (too many variables)
5. [ ] Validate on out-of-sample data
6. [ ] Check forward test results
7. [ ] Prefer consistency over raw profit
8. [ ] Consider drawdown and recovery factor
9. [ ] Test on multiple symbols if multi-symbol
10. [ ] Backtest ≠ Future performance guarantee

---

## 📞 EMERGENCY PROCEDURES

### If EA Malfunctions
1. **Immediately** disable AutoTrading
2. Close all open positions manually
3. Check "Experts" log for errors
4. Restart MT5
5. Re-attach EA with default settings
6. Test on demo before re-enabling

### If Account Losing Rapidly
1. **STOP** the EA immediately
2. Assess open positions
3. Check if market conditions changed drastically
4. Review recent trades in history
5. Reduce risk or adjust parameters
6. Resume only after understanding what went wrong

### If Unexpected Behavior
1. Take screenshots of everything
2. Copy "Experts" log
3. Note exact parameters used
4. Review recent trades
5. Test issue on demo account
6. Restore to working configuration

---

## 🔧 PARAMETER TEMPLATES (Copy/Paste)

### Template 1: Ultra Conservative
```
RiskPercent = 0.5
HTF = PERIOD_D1
LTF = PERIOD_H4
RR_Ratio = 3.0
MaxSimultaneousTrades = 1
MaxDailyTrades = 2
Require_HTF_Alignment = true
Min_Confluence_Factors = 2
Use_Kill_Zones = true
Confirmation_Type = REJECTION
```

### Template 2: Balanced
```
RiskPercent = 1.0
HTF = PERIOD_H4
LTF = PERIOD_H1
RR_Ratio = 2.0
MaxSimultaneousTrades = 2
MaxDailyTrades = 4
Require_HTF_Alignment = true
Min_Confluence_Factors = 2
Use_Session_Filter = true
Confirmation_Type = REJECTION
```

### Template 3: Scalping
```
RiskPercent = 1.5
HTF = PERIOD_H1
LTF = PERIOD_M15
RR_Ratio = 1.5
MaxSimultaneousTrades = 3
MaxDailyTrades = 10
Require_HTF_Alignment = false
Min_Confluence_Factors = 1
Use_Kill_Zones = true
Confirmation_Type = DISPLACEMENT
Min_Displacement_Pips = 10
Entry_On_Close = false
```

---

## 📚 FURTHER LEARNING

### Recommended SMC Resources
1. ICT (Inner Circle Trader) YouTube channel
2. Smart Money Concepts courses
3. Order flow and volume analysis
4. Institutional trading patterns

### MT5 Resources
1. MQL5.com documentation
2. MT5 Strategy Tester guide
3. MQL5 forums for EA support

### Risk Management Books
1. "The New Trading for a Living" - Alexander Elder
2. "Trade Your Way to Financial Freedom" - Van K. Tharp
3. "Market Wizards" series - Jack Schwager

---

## 📝 QUICK INSTALLATION REMINDER

1. Copy `Advanced_SMC_EA.mq5` to `MT5/MQL5/Experts/`
2. Open MetaEditor (F4)
3. Compile the EA (F7)
4. Drag EA onto chart
5. Enable AutoTrading (green button)
6. ✅ Done!

---

## 🎯 SUCCESS METRICS TO TRACK

### Weekly
- [ ] Win rate
- [ ] Average RR achieved
- [ ] Max single trade loss
- [ ] Max consecutive losses
- [ ] Trades taken vs. signals generated

### Monthly
- [ ] Total return %
- [ ] Max drawdown
- [ ] Profit factor
- [ ] Sharpe ratio
- [ ] Average trade duration
- [ ] Best/worst days

### Quarterly
- [ ] Consistency across months
- [ ] Parameter adjustments made
- [ ] New symbols tested
- [ ] System improvements
- [ ] Personal trading psychology notes

---

**Keep this card handy for quick reference while trading!**

**Remember: Discipline + Patience + Risk Management = Success**

---

*Version 1.0 - Advanced SMC EA Quick Reference*
*Print this and keep it near your trading desk!*
