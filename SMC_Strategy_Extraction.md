# ADVANCED SMC STRATEGY EXTRACTION
## Complete Trading Methodology for MT5 EA Development

---

## 1️⃣ BUY RULES (LONG ENTRIES)

### A. Market Structure Requirements
**Higher Timeframe (HTF) Bias - BULLISH:**
- HTF must show bullish market structure (HH + HL pattern)
- Most recent swing high > previous swing high
- Most recent swing low > previous swing low
- HTF can be H4, Daily, or Weekly (configurable)

**Lower Timeframe (LTF) Structure:**
- LTF must show Break of Structure (BOS) to the upside
  - BOS = price closes above previous swing high
  - Creates new HH on LTF
- OR Change of Character (CHoCH) from bearish to bullish
  - CHoCH = first break of bearish structure (close above last lower high)
- LTF typically M15, M30, or H1 (configurable)

### B. Order Block (OB) Requirements - BULLISH OB
**Identification:**
- Bullish OB = last bearish candle before strong bullish move
- "Strong move" defined as: next candle closes at least X pips above OB high
- Displacement threshold (X pips) = configurable parameter
- OB remains valid until fully mitigated (price fully closes through it)

**Bullish OB Criteria:**
1. Candle must be bearish (Close < Open)
2. Followed by strong bullish displacement
3. Price must not have fully mitigated the OB yet
4. OB body = from Open to Close of the bearish candle
5. OB can include wicks (configurable: body-only or with-wicks)

**OB Validation:**
- OB created during bullish BOS or CHoCH
- Located within recent market structure (last X candles lookback)
- Not overlapping with older, invalid OBs

### C. Fair Value Gap (FVG) Requirements - BULLISH FVG
**Identification:**
- Bullish FVG = gap between candle 1 high and candle 3 low
- Must have 3 consecutive candles
- Gap = Candle1.High < Candle3.Low (inefficiency)
- Minimum gap size = X pips or Y% of ATR (configurable)

**Bullish FVG Criteria:**
1. Candle 2 (middle) must show strong bullish momentum
2. Gap size ≥ minimum threshold
3. FVG has not been fully filled yet
4. FVG boundaries: Top = Candle3.Low, Bottom = Candle1.High
5. Created during or after bullish BOS/CHoCH

**FVG Validation:**
- Located within bullish market structure
- Not fully filled (price hasn't closed through entire gap)
- Recent FVG (within last X candles)

### D. Entry Confirmation Requirements
**Price Action Confirmation (at least ONE required):**
1. **Rejection from OB:**
   - Price enters bullish OB zone
   - Forms bullish rejection candle (long lower wick, close in upper 50% of body)
   - Rejection candle body ≥ minimum size (e.g., 50% of recent avg candle size)

2. **Rejection from FVG:**
   - Price enters bullish FVG zone
   - Forms bullish rejection candle
   - Closes in upper portion of FVG (upper 50%)

3. **Confluence Entry (BEST):**
   - Price touches both OB AND FVG simultaneously
   - Forms bullish rejection candle
   - OB and FVG overlap or are within X pips of each other

4. **Displacement Confirmation:**
   - After touching OB/FVG, immediate strong bullish candle
   - Candle closes X pips above entry zone
   - Volume surge (if using volume, optional)

**Entry Trigger:**
- Entry on CLOSE of confirmation candle
- OR entry on BREAK of confirmation candle high + X pips (configurable)
- Must occur within X candles of OB/FVG touch (time-based filter)

### E. Higher Timeframe Alignment
**HTF Bias Check (REQUIRED):**
- Daily/H4 trend must be bullish
- Can use:
  - Market structure (HH/HL on HTF)
  - OR HTF EMA (optional: 20/50/200 EMA, price above = bullish)
  - OR HTF Swing analysis
- If HTF bearish, NO BUY trades allowed

### F. Additional BUY Filters
1. **Liquidity Sweep (Optional but Recommended):**
   - Before BOS, price swept sell-side liquidity (went below recent low)
   - Then reversed strongly (liquidity grab)

2. **Premium/Discount Zone:**
   - Entry should be in discount zone (lower 50% of recent range)
   - Range = HTF high to HTF low
   - Buying at premium (upper 50%) = lower probability

3. **Session Filter:**
   - Prefer entries during high-liquidity sessions (London, NY)
   - Avoid entries during Asian session (optional filter)

---

## 2️⃣ SELL RULES (SHORT ENTRIES)

### A. Market Structure Requirements
**Higher Timeframe (HTF) Bias - BEARISH:**
- HTF must show bearish market structure (LL + LH pattern)
- Most recent swing low < previous swing low
- Most recent swing high < previous swing high
- HTF can be H4, Daily, or Weekly (configurable)

**Lower Timeframe (LTF) Structure:**
- LTF must show Break of Structure (BOS) to the downside
  - BOS = price closes below previous swing low
  - Creates new LL on LTF
- OR Change of Character (CHoCH) from bullish to bearish
  - CHoCH = first break of bullish structure (close below last higher low)

### B. Order Block Requirements - BEARISH OB
**Identification:**
- Bearish OB = last bullish candle before strong bearish move
- "Strong move" = next candle closes at least X pips below OB low
- OB remains valid until fully mitigated

**Bearish OB Criteria:**
1. Candle must be bullish (Close > Open)
2. Followed by strong bearish displacement
3. Price must not have fully mitigated the OB yet
4. OB body = from Open to Close of the bullish candle
5. OB can include wicks (configurable)

### C. Fair Value Gap Requirements - BEARISH FVG
**Identification:**
- Bearish FVG = gap between candle 1 low and candle 3 high
- Must have 3 consecutive candles
- Gap = Candle1.Low > Candle3.High (inefficiency)

**Bearish FVG Criteria:**
1. Candle 2 (middle) must show strong bearish momentum
2. Gap size ≥ minimum threshold
3. FVG has not been fully filled yet
4. FVG boundaries: Top = Candle1.Low, Bottom = Candle3.High
5. Created during or after bearish BOS/CHoCH

### D. Entry Confirmation Requirements
**Price Action Confirmation (at least ONE required):**
1. **Rejection from OB:**
   - Price enters bearish OB zone
   - Forms bearish rejection candle (long upper wick, close in lower 50% of body)

2. **Rejection from FVG:**
   - Price enters bearish FVG zone
   - Forms bearish rejection candle
   - Closes in lower portion of FVG

3. **Confluence Entry (BEST):**
   - Price touches both OB AND FVG simultaneously
   - Forms bearish rejection candle

4. **Displacement Confirmation:**
   - After touching OB/FVG, immediate strong bearish candle

**Entry Trigger:**
- Entry on CLOSE of confirmation candle
- OR entry on BREAK of confirmation candle low - X pips

### E. Higher Timeframe Alignment
- Daily/H4 trend must be bearish (LL/LH)
- If HTF bullish, NO SELL trades allowed

### F. Additional SELL Filters
1. **Liquidity Sweep:**
   - Price swept buy-side liquidity (went above recent high)
   - Then reversed strongly

2. **Premium/Discount Zone:**
   - Entry should be in premium zone (upper 50% of recent range)
   - Selling at discount = lower probability

---

## 3️⃣ INDICATORS & DATA USED

### Primary Data (Price Action Only)
- **OHLC Data:** Open, High, Low, Close of each candle
- **Swing Highs/Lows:** For structure analysis
- **No traditional indicators required**

### Optional Indicators (for enhanced filtering)
1. **ATR (Average True Range):**
   - Purpose: Define minimum gap size for FVGs
   - Period: 14 (configurable)
   - Usage: FVG_min_size = ATR * multiplier (e.g., 0.5)

2. **EMA (Exponential Moving Average) - Optional:**
   - Purpose: HTF trend confirmation
   - Periods: 20, 50, 200 (configurable)
   - Usage: Price above EMA = bullish bias helper

3. **Volume (Optional):**
   - Purpose: Confirm displacement moves
   - Usage: Volume spike = higher conviction

### Derived Data Structures
- **Swing Points Array:** Store recent swing highs and lows
- **OB Array:** Store all valid Order Blocks with properties
- **FVG Array:** Store all valid Fair Value Gaps
- **BOS/CHoCH Events:** Mark structure breaks

---

## 4️⃣ EXACT SETTINGS & PARAMETERS

### Timeframe Configuration
```
HTF_Timeframe = PERIOD_D1 (Daily) // or H4, W1
LTF_Execution_Timeframe = PERIOD_H1 (1 Hour) // or M15, M30
Current_Chart_Timeframe = PERIOD_M15 (15 Minutes) // EA runs on this
```

### Lookback Periods
```
Swing_Detection_Period = 20 // bars to left/right for swing detection
OB_Validity_Period = 100 // bars - OB expires if not tested
FVG_Validity_Period = 50 // bars - FVG expires if not filled
Structure_Lookback = 200 // bars for HTF structure analysis
```

### Displacement & Momentum
```
Min_Displacement_Pips = 20 // minimum move to create valid OB
Min_FVG_Size_Pips = 10 // minimum gap size for FVG
Min_FVG_Size_ATR_Multiplier = 0.3 // OR use ATR-based sizing
ATR_Period = 14
Use_ATR_For_Sizing = true // prefer ATR over fixed pips
```

### Order Block Settings
```
OB_Type = BODY_ONLY // or WITH_WICKS
OB_Extension_Factor = 1.0 // extend OB by X% (for larger zone)
Max_Active_OBs = 5 // track up to 5 most recent OBs per side
```

### Fair Value Gap Settings
```
FVG_Fill_Type = FULL // or PARTIAL (50%)
FVG_Extension_Factor = 1.0
Max_Active_FVGs = 3
```

### Entry Confirmation
```
Confirmation_Type = REJECTION_CANDLE // or DISPLACEMENT, CLOSE
Min_Rejection_Wick_Ratio = 0.6 // wick must be 60% of total candle
Entry_On_Close = true // enter on candle close vs. break
Entry_Offset_Pips = 2 // add buffer above/below entry
Max_Candles_After_Touch = 3 // entry must occur within X candles
```

### Structure Detection
```
Min_Swing_Size_Pips = 30 // minimum swing leg size
BOS_Confirmation = CLOSE // or WICK (must close beyond or just wick)
CHoCH_Confirmation = CLOSE
```

---

## 5️⃣ TIME & SESSION FILTERS

### Trading Sessions
```
Use_Session_Filter = true
```

**London Session:**
```
London_Start = 08:00 (GMT)
London_End = 16:00 (GMT)
Allow_London_Trading = true
```

**New York Session:**
```
NY_Start = 13:00 (GMT)
NY_End = 21:00 (GMT)
Allow_NY_Trading = true
```

**Asian Session:**
```
Asian_Start = 00:00 (GMT)
Asian_End = 08:00 (GMT)
Allow_Asian_Trading = false // typically avoid
```

### Kill Zones (High Probability Windows)
```
Use_Kill_Zones = true // ICT concept

// London Kill Zone
London_KZ_Start = 02:00 (NY time) // 07:00 GMT
London_KZ_End = 05:00 (NY time) // 10:00 GMT

// NY Kill Zone  
NY_KZ_Start = 08:30 (NY time) // 13:30 GMT
NY_KZ_End = 11:00 (NY time) // 16:00 GMT

// Only trade during kill zones if enabled
```

### Time Filters
```
Avoid_News_Trading = true
News_Buffer_Minutes = 30 // avoid trading X mins before/after major news
Avoid_Friday_After = 12:00 // avoid late Friday trades
Max_Trade_Duration_Hours = 24 // close trades if open > X hours
```

---

## 6️⃣ RISK & MONEY MANAGEMENT

### Position Sizing
```
Risk_Type = PERCENT // or FIXED_LOT
Risk_Percent = 1.0 // risk 1% of equity per trade
Fixed_Lot_Size = 0.01 // if using fixed lots
Max_Lot_Size = 1.0 // cap maximum position size
Min_Lot_Size = 0.01 // minimum allowed
```

### Stop Loss Placement
```
SL_Type = OB_EXTREME // or FVG_BOUNDARY, SWING_POINT, FIXED_PIPS

// For LONG trades:
SL_Long = OB_Low - Buffer_Pips
// or = FVG_Low - Buffer_Pips  
// or = Recent_Swing_Low - Buffer_Pips

// For SHORT trades:
SL_Short = OB_High + Buffer_Pips
// or = FVG_High + Buffer_Pips
// or = Recent_Swing_High + Buffer_Pips

SL_Buffer_Pips = 5 // add safety buffer beyond zone
Min_SL_Pips = 15 // minimum SL distance
Max_SL_Pips = 100 // maximum SL distance (reject trade if larger)
```

### Take Profit Placement
```
TP_Type = RISK_REWARD // or LIQUIDITY_TARGET, STRUCTURE_TARGET

// Risk:Reward Ratio
Default_RR_Ratio = 2.0 // 1:2 RR minimum
TP_Long = Entry + (SL_Distance * RR_Ratio)
TP_Short = Entry - (SL_Distance * RR_Ratio)

// Alternative: Liquidity Target
Liquidity_Target_Type = RECENT_HIGH // or RECENT_LOW, SWING_EXTREME
TP_Long = Next_Major_High - Buffer_Pips
TP_Short = Next_Major_Low + Buffer_Pips

// Alternative: Structure Target
TP_Long = Next_Resistance_Level
TP_Short = Next_Support_Level

Use_Multiple_TPs = true // partial profit taking
TP1_Percent = 50 // close 50% at 1:1 RR
TP1_RR = 1.0
TP2_Percent = 50 // close 50% at 1:2 RR
TP2_RR = 2.0
```

### Trade Management
```
Max_Simultaneous_Trades = 1 // only 1 position open at a time
Max_Daily_Trades = 3 // maximum trades per day
Max_Daily_Loss_Percent = 3.0 // stop trading if lose 3% in a day
Max_Consecutive_Losses = 3 // stop after 3 losses in a row
```

### Scaling & Runners
```
Use_Partial_Exits = true
Close_50_At_1R = true // close 50% at 1:1 RR
Trail_Stop_After_1R = true // start trailing after 1R achieved
Trail_Stop_Distance_Pips = 20 // trail by X pips
```

---

## 7️⃣ FILTERS & INVALIDATION

### Trade Entry Filters
1. **Spread Filter:**
```
Max_Spread_Pips = 3.0 // reject entry if spread > X pips
```

2. **Volatility Filter:**
```
Min_ATR = 0.0005 // minimum ATR to trade (avoid dead markets)
Max_ATR = 0.0200 // maximum ATR (avoid excessive volatility)
```

3. **Trend Filter:**
```
Require_HTF_Alignment = true // MUST have HTF bias
HTF_Strength_Minimum = 2 // require at least 2 HH/HL (or LL/LH)
```

4. **Structure Filter:**
```
Require_BOS_Or_CHoCH = true // MUST have structure break
Allow_Counter_Trend = false // no trading against HTF
```

5. **Confluence Filter:**
```
Min_Confluence_Factors = 2 // require at least 2 of: OB, FVG, Liquidity
Prefer_OB_FVG_Overlap = true // best entries have both
```

### Setup Invalidation Rules

**BUY Setup Invalidated When:**
1. Price closes below bullish OB without proper rejection
2. HTF changes to bearish (LL/LH forms)
3. LTF creates bearish BOS (breaks below recent low)
4. OB or FVG expires (too old - beyond validity period)
5. FVG gets fully filled without reaction
6. Liquidity sweep to downside (new LL formed)

**SELL Setup Invalidated When:**
1. Price closes above bearish OB without proper rejection
2. HTF changes to bullish (HH/HL forms)
3. LTF creates bullish BOS (breaks above recent high)
4. OB or FVG expires
5. FVG gets fully filled without reaction
6. Liquidity sweep to upside (new HH formed)

**General Invalidation:**
- News event occurs (avoid trading during high-impact news)
- Market closed or low liquidity period
- Maximum SL distance exceeded
- Spread widens beyond acceptable level

---

## 8️⃣ VISUAL → ALGORITHMIC LOGIC CONVERSION

### Example 1: Bullish Order Block Detection

**Visual Description (from PDFs):**
"The last red candle before a strong bullish move creates a bullish OB"

**Algorithmic Implementation:**
```
For each candle i from most recent to oldest (up to lookback period):
  
  IF Candle[i].Close < Candle[i].Open (bearish candle)
  AND Candle[i+1].Close > Candle[i].High + Min_Displacement_Pips (strong bullish move)
  AND No_OB_Overlap_At_This_Level (check existing OBs)
  THEN:
    Create_Bullish_OB(
      Top = Candle[i].Open,
      Bottom = Candle[i].Close,
      High_With_Wick = Candle[i].High,
      Low_With_Wick = Candle[i].Low,
      Creation_Time = Candle[i].Time,
      Is_Valid = true
    )
```

### Example 2: Break of Structure (BOS) Detection

**Visual Description:**
"Price breaks above previous high with a candle close"

**Algorithmic Implementation:**
```
// Find recent swing high
Swing_High = Find_Recent_Swing_High(lookback_period)

// Check for BOS
IF Current_Candle.Close > Swing_High.Price
AND Current_Candle_Confirmed (candle closed)
THEN:
  BOS_Bullish = true
  New_HH_Created = true
  Update_Market_Structure(BULLISH)
  
  // Mark BOS level for reference
  BOS_Level = Swing_High.Price
  BOS_Time = Current_Time
```

### Example 3: Fair Value Gap Identification

**Visual Description:**
"A gap between candle 1 high and candle 3 low with no overlap"

**Algorithmic Implementation:**
```
For i = 2 to Total_Candles - 1:
  
  Candle1_High = High[i]
  Candle2 = i (middle candle)
  Candle3_Low = Low[i-2]
  
  // Check for bullish FVG
  IF Candle3_Low > Candle1_High (gap exists)
  AND (Candle3_Low - Candle1_High) >= Min_FVG_Size
  AND Candle2_Is_Bullish_Impulse (large bullish candle)
  AND Not_Already_Filled (check if price entered gap)
  THEN:
    Create_Bullish_FVG(
      Top = Candle3_Low,
      Bottom = Candle1_High,
      Gap_Size = Candle3_Low - Candle1_High,
      Creation_Time = Time[i-2],
      Fill_Status = UNFILLED,
      Is_Valid = true
    )
```

### Example 4: Entry Confirmation - Rejection Candle

**Visual Description:**
"Price enters OB zone and creates a bullish candle with long lower wick"

**Algorithmic Implementation:**
```
// Check if price touched OB
IF Low[0] <= OB.Top AND Low[0] >= OB.Bottom (price in OB zone)
THEN:
  
  // Check for bullish rejection
  Candle_Body = MathAbs(Close[0] - Open[0])
  Lower_Wick = (Open[0] < Close[0] ? Open[0] : Close[0]) - Low[0]
  Upper_Wick = High[0] - (Open[0] > Close[0] ? Open[0] : Close[0])
  Total_Range = High[0] - Low[0]
  
  IF Close[0] > Open[0] (bullish candle)
  AND Lower_Wick / Total_Range >= Min_Rejection_Wick_Ratio (60%)
  AND Close[0] >= (High[0] + Low[0]) / 2 (close in upper half)
  AND Candle_Body >= Min_Candle_Body_Size
  THEN:
    Entry_Signal = BUY
    Entry_Price = Close[0] OR High[0] + Entry_Offset_Pips
    SL_Price = OB.Bottom - SL_Buffer_Pips
    TP_Price = Entry_Price + (Entry_Price - SL_Price) * RR_Ratio
    
    Execute_Trade()
```

### Example 5: HTF Bias Determination

**Visual Description:**
"Daily chart shows higher highs and higher lows = bullish bias"

**Algorithmic Implementation:**
```
// Analyze HTF (e.g., Daily chart)
Array Swing_Highs[];
Array Swing_Lows[];

// Collect recent swings (last 3-5 swings)
Swing_Highs = Find_All_Swing_Highs(HTF, lookback=50)
Swing_Lows = Find_All_Swing_Lows(HTF, lookback=50)

// Check trend
Bullish_Structure = true
Bearish_Structure = true

For i = 1 to ArraySize(Swing_Highs) - 1:
  IF Swing_Highs[i] <= Swing_Highs[i-1]:
    Bullish_Structure = false
    
For i = 1 to ArraySize(Swing_Lows) - 1:
  IF Swing_Lows[i] <= Swing_Lows[i-1]:
    Bullish_Structure = false
  IF Swing_Lows[i] >= Swing_Lows[i-1]:
    Bearish_Structure = false

// Determine bias
IF Bullish_Structure:
  HTF_Bias = BULLISH
  Allow_BUY = true
  Allow_SELL = false
  
ELSE IF Bearish_Structure:
  HTF_Bias = BEARISH
  Allow_BUY = false
  Allow_SELL = true
  
ELSE:
  HTF_Bias = RANGING
  Allow_BUY = false // or use with caution
  Allow_SELL = false
```

### Example 6: Liquidity Sweep Detection

**Visual Description:**
"Price sweeps below recent low then reverses sharply upward"

**Algorithmic Implementation:**
```
Recent_Low = Find_Recent_Swing_Low(lookback=20)
Recent_Low_Price = Recent_Low.Price
Recent_Low_Time = Recent_Low.Time

// Check for sweep
IF Low[1] < Recent_Low_Price (swept below low)
AND Close[1] > Recent_Low_Price (closed back above)
AND Close[0] > Close[1] (continued upward)
AND (Close[0] - Low[1]) >= Min_Displacement_Pips (sharp reversal)
THEN:
  Liquidity_Sweep_Bullish = true
  Sweep_Level = Recent_Low_Price
  
  // This increases probability for BUY setup
  Setup_Quality_Score += 20 // bonus points
  
  // Look for OB/FVG near sweep level for entry
```

---

## ASSUMPTIONS & CLARIFICATIONS

### Assumptions Made (Due to PDF Image Format):
1. **Swing Detection:** Using standard pivot high/low logic (N bars left, N bars right)
2. **Displacement:** Defined as price move ≥ X pips or Y*ATR
3. **Confirmation:** Prefer candle close over wick-based entries
4. **OB Mitigation:** Full mitigation = price closes through entire OB zone
5. **FVG Fill:** Full fill = price closes through entire gap

### Conservative Defaults:
- Single trade at a time (no pyramiding by default)
- 1% risk per trade (industry standard)
- 1:2 RR minimum (conservative)
- Require HTF alignment (no counter-trend)
- Session filtering enabled (avoid low liquidity)

### Not Defined (Will Be Configurable):
- Specific timeframe combinations (user can adjust)
- Exact pip values (will use ATR-relative when possible)
- News calendar integration (optional feature)
- Broker-specific adjustments (slippage, execution)

---

## NEXT STEPS

With this extraction complete, I will now proceed to:
1. **Build the complete MQL5 Expert Advisor**
2. **Implement all logic exactly as extracted**
3. **Create comprehensive input parameters**
4. **Add proper error handling and safety checks**
5. **Provide installation and usage instructions**

This strategy extraction is based on industry-standard SMC principles. If the PDFs contain specific variations or additional rules, please let me know and I'll adjust the EA accordingly.
