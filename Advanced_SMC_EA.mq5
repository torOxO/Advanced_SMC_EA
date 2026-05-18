//+------------------------------------------------------------------+
//|                                            Advanced_SMC_EA.mq5   |
//|                                 Copyright 2024, SMC Trader Pro   |
//|                                                                  |
//+------------------------------------------------------------------+
#property copyright "SMC Trader Pro"
#property link      ""
#property version   "1.00"
#property description "Advanced Smart Money Concepts Expert Advisor"
#property description "Based on Order Blocks, Fair Value Gaps, and Market Structure"

//+------------------------------------------------------------------+
//| Input Parameters                                                  |
//+------------------------------------------------------------------+

//=== TIMEFRAME SETTINGS ===
input group "═══════ TIMEFRAME CONFIGURATION ═══════"
input ENUM_TIMEFRAMES inp_HTF_Timeframe = PERIOD_D1;          // Higher Timeframe (Bias)
input ENUM_TIMEFRAMES inp_LTF_Timeframe = PERIOD_H1;          // Lower Timeframe (Execution)

//=== RISK MANAGEMENT ===
input group "═══════ RISK & MONEY MANAGEMENT ═══════"
input double inp_RiskPercent = 1.0;                            // Risk Per Trade (%)
input double inp_FixedLotSize = 0.01;                          // Fixed Lot Size
input bool inp_UseFixedLot = false;                            // Use Fixed Lot Instead of Risk%
input double inp_MaxLotSize = 1.0;                             // Maximum Lot Size
input double inp_MinLotSize = 0.01;                            // Minimum Lot Size
input int inp_MaxSimultaneousTrades = 1;                       // Max Simultaneous Trades
input int inp_MaxDailyTrades = 3;                              // Max Trades Per Day
input double inp_MaxDailyLossPercent = 3.0;                    // Max Daily Loss %
input int inp_MaxConsecutiveLosses = 3;                        // Max Consecutive Losses

//=== STOP LOSS & TAKE PROFIT ===
input group "═══════ STOP LOSS & TAKE PROFIT ═══════"
enum SL_TYPE {
   SL_OB_EXTREME,      // Order Block Extreme
   SL_FVG_BOUNDARY,    // Fair Value Gap Boundary
   SL_SWING_POINT,     // Recent Swing Point
   SL_FIXED_PIPS       // Fixed Pips
};
input SL_TYPE inp_SL_Type = SL_OB_EXTREME;                     // Stop Loss Type
input int inp_SL_Buffer_Pips = 5;                              // SL Buffer (pips)
input int inp_Min_SL_Pips = 15;                                // Minimum SL Distance (pips)
input int inp_Max_SL_Pips = 100;                               // Maximum SL Distance (pips)
input int inp_Fixed_SL_Pips = 30;                              // Fixed SL if using Fixed Type

enum TP_TYPE {
   TP_RISK_REWARD,     // Risk:Reward Ratio
   TP_LIQUIDITY,       // Liquidity Target
   TP_STRUCTURE        // Structure Target
};
input TP_TYPE inp_TP_Type = TP_RISK_REWARD;                    // Take Profit Type
input double inp_Default_RR_Ratio = 2.0;                       // Default RR Ratio (1:X)
input bool inp_UseMultipleTPs = true;                          // Use Multiple TPs
input double inp_TP1_Percent = 50;                             // TP1 Close % of Position
input double inp_TP1_RR = 1.0;                                 // TP1 RR Ratio
input double inp_TP2_RR = 2.0;                                 // TP2 RR Ratio

//=== ORDER BLOCK SETTINGS ===
input group "═══════ ORDER BLOCK (OB) SETTINGS ═══════"
enum OB_TYPE {
   OB_BODY_ONLY,       // Body Only
   OB_WITH_WICKS       // Include Wicks
};
input OB_TYPE inp_OB_Type = OB_BODY_ONLY;                      // Order Block Type
input int inp_Min_Displacement_Pips = 20;                      // Min Displacement for OB (pips)
input int inp_OB_Validity_Period = 100;                        // OB Validity Period (bars)
input int inp_Max_Active_OBs = 5;                              // Max Active OBs Per Side

//=== FAIR VALUE GAP SETTINGS ===
input group "═══════ FAIR VALUE GAP (FVG) SETTINGS ═══════"
input int inp_Min_FVG_Size_Pips = 10;                          // Min FVG Size (pips)
input bool inp_Use_ATR_For_FVG = true;                         // Use ATR for FVG Sizing
input double inp_FVG_ATR_Multiplier = 0.3;                     // FVG Min Size (ATR * X)
input int inp_ATR_Period = 14;                                 // ATR Period
input int inp_FVG_Validity_Period = 50;                        // FVG Validity Period (bars)
input int inp_Max_Active_FVGs = 3;                             // Max Active FVGs Per Side

//=== MARKET STRUCTURE ===
input group "═══════ MARKET STRUCTURE SETTINGS ═══════"
input int inp_Swing_Detection_Period = 20;                     // Swing Detection Period (bars)
input int inp_Min_Swing_Size_Pips = 30;                        // Min Swing Size (pips)
input int inp_Structure_Lookback = 200;                        // Structure Lookback (bars)
input bool inp_Require_HTF_Alignment = true;                   // Require HTF Bias Alignment
input int inp_HTF_Strength_Minimum = 2;                        // Min HTF Swings for Trend

//=== ENTRY CONFIRMATION ===
input group "═══════ ENTRY CONFIRMATION SETTINGS ═══════"
enum CONFIRMATION_TYPE {
   CONF_REJECTION,     // Rejection Candle
   CONF_DISPLACEMENT,  // Displacement
   CONF_CLOSE          // Close in Zone
};
input CONFIRMATION_TYPE inp_Confirmation_Type = CONF_REJECTION; // Confirmation Type
input double inp_Min_Rejection_Wick_Ratio = 0.6;               // Min Wick Ratio (0.0-1.0)
input bool inp_Entry_On_Close = true;                          // Enter On Candle Close
input int inp_Entry_Offset_Pips = 2;                           // Entry Offset (pips)
input int inp_Max_Candles_After_Touch = 3;                     // Max Candles After Touch

//=== FILTERS ===
input group "═══════ TRADE FILTERS ═══════"
input double inp_Max_Spread_Pips = 3.0;                        // Max Spread (pips)
input double inp_Min_ATR = 0.0005;                             // Min ATR to Trade
input double inp_Max_ATR = 0.0200;                             // Max ATR to Trade
input bool inp_Require_BOS_Or_CHoCH = true;                    // Require BOS/CHoCH
input bool inp_Allow_Counter_Trend = false;                    // Allow Counter-Trend Trades
input int inp_Min_Confluence_Factors = 2;                      // Min Confluence Factors
input bool inp_Prefer_OB_FVG_Overlap = true;                   // Prefer OB+FVG Confluence

//=== TIME FILTERS ===
input group "═══════ TIME & SESSION FILTERS ═══════"
input bool inp_Use_Session_Filter = true;                      // Use Session Filter
input bool inp_Allow_London_Trading = true;                    // Trade London Session
input bool inp_Allow_NY_Trading = true;                        // Trade New York Session
input bool inp_Allow_Asian_Trading = false;                    // Trade Asian Session
input bool inp_Use_Kill_Zones = true;                          // Use Kill Zones Only
input int inp_London_KZ_Start = 7;                             // London KZ Start (GMT hour)
input int inp_London_KZ_End = 10;                              // London KZ End (GMT hour)
input int inp_NY_KZ_Start = 13;                                // NY KZ Start (GMT hour)
input int inp_NY_KZ_End = 16;                                  // NY KZ End (GMT hour)
input bool inp_Avoid_Friday_After = true;                      // Avoid Late Friday
input int inp_Friday_Close_Hour = 12;                          // Friday Stop Hour (GMT)

//=== TRADE MANAGEMENT ===
input group "═══════ TRADE MANAGEMENT ═══════"
input bool inp_Use_Breakeven = true;                           // Move to Breakeven
input double inp_Breakeven_At_RR = 1.0;                        // Breakeven at RR
input int inp_Breakeven_Profit_Pips = 5;                       // Breakeven + Profit (pips)
input bool inp_Use_Trailing_Stop = true;                       // Use Trailing Stop
input double inp_Trail_After_RR = 1.0;                         // Start Trail After RR
input int inp_Trail_Distance_Pips = 20;                        // Trail Distance (pips)
input int inp_Trail_Step_Pips = 5;                             // Trail Step (pips)

//=== EA BEHAVIOR ===
input group "═══════ EA BEHAVIOR ═══════"
input int inp_Magic_Number = 123456;                           // Magic Number
input string inp_Trade_Comment = "SMC_EA";                     // Trade Comment
input bool inp_Show_Info_Panel = true;                         // Show Info Panel
input bool inp_Draw_OBs = true;                                // Draw Order Blocks
input bool inp_Draw_FVGs = true;                               // Draw Fair Value Gaps
input bool inp_Draw_Structure = true;                          // Draw Structure Lines
input bool inp_Alert_On_Signal = false;                        // Alert on Trade Signal

//+------------------------------------------------------------------+
//| Global Variables                                                  |
//+------------------------------------------------------------------+

// Structure for Order Blocks
struct OrderBlock {
   datetime time;
   double top;
   double bottom;
   double high_wick;
   double low_wick;
   bool is_bullish;
   bool is_valid;
   int creation_bar;
   bool is_tested;
};

// Structure for Fair Value Gaps
struct FairValueGap {
   datetime time;
   double top;
   double bottom;
   double gap_size;
   bool is_bullish;
   bool is_valid;
   int creation_bar;
   bool is_filled;
   double fill_percent;
};

// Structure for Swing Points
struct SwingPoint {
   datetime time;
   double price;
   bool is_high;
   int bar_index;
};

// Arrays for tracking structures
OrderBlock BullishOBs[];
OrderBlock BearishOBs[];
FairValueGap BullishFVGs[];
FairValueGap BearishFVGs[];
SwingPoint SwingHighs[];
SwingPoint SwingLows[];

// Trading state variables
int TradesToday = 0;
int ConsecutiveLosses = 0;
double DailyPL = 0;
datetime LastTradeDate = 0;
bool DailyLimitReached = false;

// HTF Bias
enum MARKET_BIAS {
   BIAS_BULLISH,
   BIAS_BEARISH,
   BIAS_RANGING
};
MARKET_BIAS HTF_Bias = BIAS_RANGING;
MARKET_BIAS LTF_Bias = BIAS_RANGING;

// Trade tracking
ulong LastOrderTicket = 0;
bool PositionModified = false;

// Indicators
int ATR_Handle;
double ATR_Buffer[];

//+------------------------------------------------------------------+
//| Expert initialization function                                    |
//+------------------------------------------------------------------+
int OnInit() {
   Print("========================================");
   Print("Advanced SMC EA - Initialization");
   Print("========================================");
   
   // Initialize arrays
   ArrayResize(BullishOBs, 0);
   ArrayResize(BearishOBs, 0);
   ArrayResize(BullishFVGs, 0);
   ArrayResize(BearishFVGs, 0);
   ArrayResize(SwingHighs, 0);
   ArrayResize(SwingLows, 0);
   
   // Initialize ATR
   ATR_Handle = iATR(_Symbol, _Period, inp_ATR_Period);
   if(ATR_Handle == INVALID_HANDLE) {
      Print("ERROR: Failed to create ATR indicator");
      return INIT_FAILED;
   }
   ArraySetAsSeries(ATR_Buffer, true);
   
   // Validate inputs
   if(!ValidateInputs()) {
      Print("ERROR: Invalid input parameters");
      return INIT_FAILED;
   }
   
   // Reset daily counters
   ResetDailyCounters();
   
   Print("Initialization successful");
   Print("HTF Timeframe: ", EnumToString(inp_HTF_Timeframe));
   Print("LTF Timeframe: ", EnumToString(inp_LTF_Timeframe));
   Print("Risk per trade: ", inp_RiskPercent, "%");
   Print("========================================");
   
   return INIT_SUCCEEDED;
}

//+------------------------------------------------------------------+
//| Expert deinitialization function                                  |
//+------------------------------------------------------------------+
void OnDeinit(const int reason) {
   Print("EA Stopped. Reason: ", reason);
   
   // Release indicator
   if(ATR_Handle != INVALID_HANDLE)
      IndicatorRelease(ATR_Handle);
   
   // Clean up chart objects
   if(inp_Draw_OBs || inp_Draw_FVGs || inp_Draw_Structure)
      ObjectsDeleteAll(0, "SMC_");
   
   Comment("");
}

//+------------------------------------------------------------------+
//| Expert tick function                                              |
//+------------------------------------------------------------------+
void OnTick() {
   // Check if new bar
   static datetime LastBarTime = 0;
   datetime CurrentBarTime = iTime(_Symbol, _Period, 0);
   bool NewBar = (CurrentBarTime != LastBarTime);
   
   if(NewBar) {
      LastBarTime = CurrentBarTime;
      
      // Reset daily counters if new day
      CheckAndResetDailyCounters();
      
      // Update ATR
      UpdateATR();
      
      // Update market structure
      UpdateMarketStructure();
      
      // Detect Order Blocks
      DetectOrderBlocks();
      
      // Detect Fair Value Gaps
      DetectFairValueGaps();
      
      // Check for trade signals
      if(!DailyLimitReached && TradesToday < inp_MaxDailyTrades) {
         CheckTradeSignals();
      }
   }
   
   // Manage open positions
   ManageOpenPositions();
   
   // Update info panel
   if(inp_Show_Info_Panel)
      UpdateInfoPanel();
}

//+------------------------------------------------------------------+
//| Validate Input Parameters                                         |
//+------------------------------------------------------------------+
bool ValidateInputs() {
   if(inp_RiskPercent <= 0 || inp_RiskPercent > 10) {
      Print("Invalid Risk Percent: ", inp_RiskPercent);
      return false;
   }
   
   if(inp_MaxLotSize < inp_MinLotSize) {
      Print("Max Lot Size must be >= Min Lot Size");
      return false;
   }
   
   if(inp_Min_SL_Pips >= inp_Max_SL_Pips) {
      Print("Min SL must be < Max SL");
      return false;
   }
   
   if(inp_Default_RR_Ratio <= 0) {
      Print("RR Ratio must be positive");
      return false;
   }
   
   return true;
}

//+------------------------------------------------------------------+
//| Update ATR                                                        |
//+------------------------------------------------------------------+
void UpdateATR() {
   if(CopyBuffer(ATR_Handle, 0, 0, 3, ATR_Buffer) < 0) {
      Print("ERROR: Failed to copy ATR buffer");
   }
}

//+------------------------------------------------------------------+
//| Get Current ATR Value                                             |
//+------------------------------------------------------------------+
double GetATR() {
   if(ArraySize(ATR_Buffer) > 0)
      return ATR_Buffer[0];
   return 0;
}

//+------------------------------------------------------------------+
//| Reset Daily Counters                                              |
//+------------------------------------------------------------------+
void ResetDailyCounters() {
   TradesToday = 0;
   DailyPL = 0;
   DailyLimitReached = false;
   LastTradeDate = TimeCurrent();
   
   Print("Daily counters reset");
}

//+------------------------------------------------------------------+
//| Check and Reset Daily Counters                                    |
//+------------------------------------------------------------------+
void CheckAndResetDailyCounters() {
   MqlDateTime now, last;
   TimeToStruct(TimeCurrent(), now);
   TimeToStruct(LastTradeDate, last);
   
   if(now.day != last.day || now.mon != last.mon || now.year != last.year) {
      ResetDailyCounters();
   }
}

//+------------------------------------------------------------------+
//| Check if Trading is Allowed by Time Filter                       |
//+------------------------------------------------------------------+
bool IsTradingTimeAllowed() {
   if(!inp_Use_Session_Filter && !inp_Use_Kill_Zones)
      return true;
   
   MqlDateTime time_struct;
   TimeToStruct(TimeCurrent(), time_struct);
   
   int current_hour = time_struct.hour;
   int day_of_week = time_struct.day_of_week;
   
   // Avoid late Friday
   if(inp_Avoid_Friday_After && day_of_week == 5 && current_hour >= inp_Friday_Close_Hour)
      return false;
   
   // Kill Zones (most restrictive)
   if(inp_Use_Kill_Zones) {
      // London Kill Zone
      if(current_hour >= inp_London_KZ_Start && current_hour < inp_London_KZ_End)
         return true;
      
      // NY Kill Zone
      if(current_hour >= inp_NY_KZ_Start && current_hour < inp_NY_KZ_End)
         return true;
      
      return false; // Outside kill zones
   }
   
   // Session Filter
   if(inp_Use_Session_Filter) {
      // Asian Session: 00:00 - 08:00 GMT
      if(current_hour >= 0 && current_hour < 8 && inp_Allow_Asian_Trading)
         return true;
      
      // London Session: 08:00 - 16:00 GMT
      if(current_hour >= 8 && current_hour < 16 && inp_Allow_London_Trading)
         return true;
      
      // NY Session: 13:00 - 21:00 GMT (overlaps with London)
      if(current_hour >= 13 && current_hour < 21 && inp_Allow_NY_Trading)
         return true;
      
      return false;
   }
   
   return true;
}

//+------------------------------------------------------------------+
//| Update Market Structure                                           |
//+------------------------------------------------------------------+
void UpdateMarketStructure() {
   // Update HTF Bias
   HTF_Bias = DetermineMarketBias(inp_HTF_Timeframe);
   
   // Update LTF Bias
   LTF_Bias = DetermineMarketBias(inp_LTF_Timeframe);
   
   // Update swing points
   UpdateSwingPoints();
}

//+------------------------------------------------------------------+
//| Determine Market Bias for Given Timeframe                        |
//+------------------------------------------------------------------+
MARKET_BIAS DetermineMarketBias(ENUM_TIMEFRAMES timeframe) {
   // Get swing highs and lows
   double swing_highs[];
   double swing_lows[];
   ArrayResize(swing_highs, 0);
   ArrayResize(swing_lows, 0);
   
   // Find recent swings
   int bars_to_check = MathMin(inp_Structure_Lookback, iBars(_Symbol, timeframe));
   
   for(int i = inp_Swing_Detection_Period; i < bars_to_check - inp_Swing_Detection_Period; i++) {
      // Check for swing high
      if(IsSwingHigh(i, timeframe)) {
         double high_price = iHigh(_Symbol, timeframe, i);
         int size = ArraySize(swing_highs);
         ArrayResize(swing_highs, size + 1);
         swing_highs[size] = high_price;
      }
      
      // Check for swing low
      if(IsSwingLow(i, timeframe)) {
         double low_price = iLow(_Symbol, timeframe, i);
         int size = ArraySize(swing_lows);
         ArrayResize(swing_lows, size + 1);
         swing_lows[size] = low_price;
      }
   }
   
   // Need at least 2 swings to determine trend
   if(ArraySize(swing_highs) < inp_HTF_Strength_Minimum || 
      ArraySize(swing_lows) < inp_HTF_Strength_Minimum)
      return BIAS_RANGING;
   
   // Check for HH/HL (bullish structure)
   bool is_bullish = true;
   for(int i = 1; i < ArraySize(swing_highs) && i < 5; i++) {
      if(swing_highs[i-1] >= swing_highs[i]) {
         is_bullish = false;
         break;
      }
   }
   
   for(int i = 1; i < ArraySize(swing_lows) && i < 5; i++) {
      if(swing_lows[i-1] >= swing_lows[i]) {
         is_bullish = false;
         break;
      }
   }
   
   if(is_bullish)
      return BIAS_BULLISH;
   
   // Check for LL/LH (bearish structure)
   bool is_bearish = true;
   for(int i = 1; i < ArraySize(swing_highs) && i < 5; i++) {
      if(swing_highs[i-1] <= swing_highs[i]) {
         is_bearish = false;
         break;
      }
   }
   
   for(int i = 1; i < ArraySize(swing_lows) && i < 5; i++) {
      if(swing_lows[i-1] <= swing_lows[i]) {
         is_bearish = false;
         break;
      }
   }
   
   if(is_bearish)
      return BIAS_BEARISH;
   
   return BIAS_RANGING;
}

//+------------------------------------------------------------------+
//| Check if Bar is Swing High                                        |
//+------------------------------------------------------------------+
bool IsSwingHigh(int bar_index, ENUM_TIMEFRAMES timeframe) {
   double center_high = iHigh(_Symbol, timeframe, bar_index);
   
   // Check bars to the left
   for(int i = 1; i <= inp_Swing_Detection_Period; i++) {
      if(iHigh(_Symbol, timeframe, bar_index + i) >= center_high)
         return false;
   }
   
   // Check bars to the right
   for(int i = 1; i <= inp_Swing_Detection_Period; i++) {
      if(iHigh(_Symbol, timeframe, bar_index - i) > center_high)
         return false;
   }
   
   return true;
}

//+------------------------------------------------------------------+
//| Check if Bar is Swing Low                                         |
//+------------------------------------------------------------------+
bool IsSwingLow(int bar_index, ENUM_TIMEFRAMES timeframe) {
   double center_low = iLow(_Symbol, timeframe, bar_index);
   
   // Check bars to the left
   for(int i = 1; i <= inp_Swing_Detection_Period; i++) {
      if(iLow(_Symbol, timeframe, bar_index + i) <= center_low)
         return false;
   }
   
   // Check bars to the right
   for(int i = 1; i <= inp_Swing_Detection_Period; i++) {
      if(iLow(_Symbol, timeframe, bar_index - i) < center_low)
         return false;
   }
   
   return true;
}

//+------------------------------------------------------------------+
//| Update Swing Points Array                                         |
//+------------------------------------------------------------------+
void UpdateSwingPoints() {
   // Clear old swings
   ArrayResize(SwingHighs, 0);
   ArrayResize(SwingLows, 0);
   
   int bars_to_check = MathMin(inp_Structure_Lookback, iBars(_Symbol, _Period));
   
   for(int i = inp_Swing_Detection_Period; i < bars_to_check - inp_Swing_Detection_Period; i++) {
      // Swing highs
      if(IsSwingHigh(i, _Period)) {
         SwingPoint sp;
         sp.time = iTime(_Symbol, _Period, i);
         sp.price = iHigh(_Symbol, _Period, i);
         sp.is_high = true;
         sp.bar_index = i;
         
         int size = ArraySize(SwingHighs);
         ArrayResize(SwingHighs, size + 1);
         SwingHighs[size] = sp;
      }
      
      // Swing lows
      if(IsSwingLow(i, _Period)) {
         SwingPoint sp;
         sp.time = iTime(_Symbol, _Period, i);
         sp.price = iLow(_Symbol, _Period, i);
         sp.is_high = false;
         sp.bar_index = i;
         
         int size = ArraySize(SwingLows);
         ArrayResize(SwingLows, size + 1);
         SwingLows[size] = sp;
      }
   }
}

//+------------------------------------------------------------------+
//| Detect Order Blocks                                               |
//+------------------------------------------------------------------+
void DetectOrderBlocks() {
   // Invalidate old OBs
   InvalidateOldOrderBlocks();
   
   // Look for new bullish OBs
   for(int i = 1; i < inp_OB_Validity_Period && i < iBars(_Symbol, _Period) - 1; i++) {
      double open_i = iOpen(_Symbol, _Period, i);
      double close_i = iClose(_Symbol, _Period, i);
      double high_i = iHigh(_Symbol, _Period, i);
      double low_i = iLow(_Symbol, _Period, i);
      
      double open_next = iOpen(_Symbol, _Period, i-1);
      double close_next = iClose(_Symbol, _Period, i-1);
      
      // Bullish OB: bearish candle followed by strong bullish move
      if(close_i < open_i) { // Bearish candle
         double displacement = close_next - high_i;
         double min_displacement = inp_Min_Displacement_Pips * _Point;
         
         if(displacement >= min_displacement) {
            // Create new bullish OB
            if(ArraySize(BullishOBs) < inp_Max_Active_OBs) {
               OrderBlock ob;
               ob.time = iTime(_Symbol, _Period, i);
               ob.top = (inp_OB_Type == OB_BODY_ONLY) ? open_i : high_i;
               ob.bottom = (inp_OB_Type == OB_BODY_ONLY) ? close_i : low_i;
               ob.high_wick = high_i;
               ob.low_wick = low_i;
               ob.is_bullish = true;
               ob.is_valid = true;
               ob.creation_bar = i;
               ob.is_tested = false;
               
               // Check if OB already exists at this level
               if(!OrderBlockExists(ob, true)) {
                  int size = ArraySize(BullishOBs);
                  ArrayResize(BullishOBs, size + 1);
                  BullishOBs[size] = ob;
                  
                  if(inp_Draw_OBs)
                     DrawOrderBlock(ob);
               }
            }
         }
      }
      
      // Bearish OB: bullish candle followed by strong bearish move
      if(close_i > open_i) { // Bullish candle
         double displacement = low_i - close_next;
         double min_displacement = inp_Min_Displacement_Pips * _Point;
         
         if(displacement >= min_displacement) {
            // Create new bearish OB
            if(ArraySize(BearishOBs) < inp_Max_Active_OBs) {
               OrderBlock ob;
               ob.time = iTime(_Symbol, _Period, i);
               ob.bottom = (inp_OB_Type == OB_BODY_ONLY) ? open_i : low_i;
               ob.top = (inp_OB_Type == OB_BODY_ONLY) ? close_i : high_i;
               ob.high_wick = high_i;
               ob.low_wick = low_i;
               ob.is_bullish = false;
               ob.is_valid = true;
               ob.creation_bar = i;
               ob.is_tested = false;
               
               if(!OrderBlockExists(ob, false)) {
                  int size = ArraySize(BearishOBs);
                  ArrayResize(BearishOBs, size + 1);
                  BearishOBs[size] = ob;
                  
                  if(inp_Draw_OBs)
                     DrawOrderBlock(ob);
               }
            }
         }
      }
   }
}

//+------------------------------------------------------------------+
//| Check if Order Block Already Exists                              |
//+------------------------------------------------------------------+
bool OrderBlockExists(const OrderBlock &ob, bool is_bullish) {
   OrderBlock obs[];
   if(is_bullish)
      ArrayCopy(obs, BullishOBs);
   else
      ArrayCopy(obs, BearishOBs);
   
   for(int i = 0; i < ArraySize(obs); i++) {
      if(MathAbs(obs[i].top - ob.top) < 10 * _Point &&
         MathAbs(obs[i].bottom - ob.bottom) < 10 * _Point) {
         return true;
      }
   }
   
   return false;
}

//+------------------------------------------------------------------+
//| Invalidate Old Order Blocks                                       |
//+------------------------------------------------------------------+
void InvalidateOldOrderBlocks() {
   // Invalidate bullish OBs
   for(int i = ArraySize(BullishOBs) - 1; i >= 0; i--) {
      int bars_since = iBarShift(_Symbol, _Period, BullishOBs[i].time);
      
      // Remove if too old
      if(bars_since > inp_OB_Validity_Period) {
         ArrayRemove(BullishOBs, i, 1);
         continue;
      }
      
      // Check if mitigated (price closed through it)
      double current_close = iClose(_Symbol, _Period, 0);
      if(current_close < BullishOBs[i].bottom) {
         BullishOBs[i].is_valid = false;
      }
   }
   
   // Invalidate bearish OBs
   for(int i = ArraySize(BearishOBs) - 1; i >= 0; i--) {
      int bars_since = iBarShift(_Symbol, _Period, BearishOBs[i].time);
      
      if(bars_since > inp_OB_Validity_Period) {
         ArrayRemove(BearishOBs, i, 1);
         continue;
      }
      
      double current_close = iClose(_Symbol, _Period, 0);
      if(current_close > BearishOBs[i].top) {
         BearishOBs[i].is_valid = false;
      }
   }
}

//+------------------------------------------------------------------+
//| Detect Fair Value Gaps                                            |
//+------------------------------------------------------------------+
void DetectFairValueGaps() {
   // Invalidate old FVGs
   InvalidateOldFVGs();
   
   double min_gap_size;
   if(inp_Use_ATR_For_FVG) {
      min_gap_size = GetATR() * inp_FVG_ATR_Multiplier;
   } else {
      min_gap_size = inp_Min_FVG_Size_Pips * _Point;
   }
   
   // Look for new FVGs
   for(int i = 2; i < inp_FVG_Validity_Period && i < iBars(_Symbol, _Period) - 1; i++) {
      double candle1_high = iHigh(_Symbol, _Period, i);
      double candle1_low = iLow(_Symbol, _Period, i);
      double candle3_high = iHigh(_Symbol, _Period, i-2);
      double candle3_low = iLow(_Symbol, _Period, i-2);
      
      // Bullish FVG: gap between candle 1 high and candle 3 low
      if(candle3_low > candle1_high) {
         double gap = candle3_low - candle1_high;
         
         if(gap >= min_gap_size && ArraySize(BullishFVGs) < inp_Max_Active_FVGs) {
            FairValueGap fvg;
            fvg.time = iTime(_Symbol, _Period, i-2);
            fvg.top = candle3_low;
            fvg.bottom = candle1_high;
            fvg.gap_size = gap;
            fvg.is_bullish = true;
            fvg.is_valid = true;
            fvg.creation_bar = i-2;
            fvg.is_filled = false;
            fvg.fill_percent = 0;
            
            if(!FVGExists(fvg, true)) {
               int size = ArraySize(BullishFVGs);
               ArrayResize(BullishFVGs, size + 1);
               BullishFVGs[size] = fvg;
               
               if(inp_Draw_FVGs)
                  DrawFVG(fvg);
            }
         }
      }
      
      // Bearish FVG: gap between candle 1 low and candle 3 high
      if(candle1_low > candle3_high) {
         double gap = candle1_low - candle3_high;
         
         if(gap >= min_gap_size && ArraySize(BearishFVGs) < inp_Max_Active_FVGs) {
            FairValueGap fvg;
            fvg.time = iTime(_Symbol, _Period, i-2);
            fvg.top = candle1_low;
            fvg.bottom = candle3_high;
            fvg.gap_size = gap;
            fvg.is_bullish = false;
            fvg.is_valid = true;
            fvg.creation_bar = i-2;
            fvg.is_filled = false;
            fvg.fill_percent = 0;
            
            if(!FVGExists(fvg, false)) {
               int size = ArraySize(BearishFVGs);
               ArrayResize(BearishFVGs, size + 1);
               BearishFVGs[size] = fvg;
               
               if(inp_Draw_FVGs)
                  DrawFVG(fvg);
            }
         }
      }
   }
}

//+------------------------------------------------------------------+
//| Check if FVG Already Exists                                       |
//+------------------------------------------------------------------+
bool FVGExists(const FairValueGap &fvg, bool is_bullish) {
   FairValueGap fvgs[];
   if(is_bullish)
      ArrayCopy(fvgs, BullishFVGs);
   else
      ArrayCopy(fvgs, BearishFVGs);
   
   for(int i = 0; i < ArraySize(fvgs); i++) {
      if(MathAbs(fvgs[i].top - fvg.top) < 5 * _Point &&
         MathAbs(fvgs[i].bottom - fvg.bottom) < 5 * _Point) {
         return true;
      }
   }
   
   return false;
}

//+------------------------------------------------------------------+
//| Invalidate Old FVGs                                               |
//+------------------------------------------------------------------+
void InvalidateOldFVGs() {
   double current_close = iClose(_Symbol, _Period, 0);
   double current_low = iLow(_Symbol, _Period, 0);
   double current_high = iHigh(_Symbol, _Period, 0);
   
   // Check bullish FVGs
   for(int i = ArraySize(BullishFVGs) - 1; i >= 0; i--) {
      int bars_since = iBarShift(_Symbol, _Period, BullishFVGs[i].time);
      
      if(bars_since > inp_FVG_Validity_Period) {
         ArrayRemove(BullishFVGs, i, 1);
         continue;
      }
      
      // Check if filled
      if(current_low <= BullishFVGs[i].bottom) {
         BullishFVGs[i].is_filled = true;
         BullishFVGs[i].is_valid = false;
      }
   }
   
   // Check bearish FVGs
   for(int i = ArraySize(BearishFVGs) - 1; i >= 0; i--) {
      int bars_since = iBarShift(_Symbol, _Period, BearishFVGs[i].time);
      
      if(bars_since > inp_FVG_Validity_Period) {
         ArrayRemove(BearishFVGs, i, 1);
         continue;
      }
      
      if(current_high >= BearishFVGs[i].top) {
         BearishFVGs[i].is_filled = true;
         BearishFVGs[i].is_valid = false;
      }
   }
}

//+------------------------------------------------------------------+
//| Check for Trade Signals                                           |
//+------------------------------------------------------------------+
void CheckTradeSignals() {
   // Pre-flight checks
   if(!IsTradingTimeAllowed())
      return;
   
   if(PositionsTotal() >= inp_MaxSimultaneousTrades)
      return;
   
   double current_spread = (SymbolInfoDouble(_Symbol, SYMBOL_ASK) - 
                           SymbolInfoDouble(_Symbol, SYMBOL_BID)) / _Point;
   if(current_spread > inp_Max_Spread_Pips)
      return;
   
   double atr = GetATR();
   if(atr < inp_Min_ATR || atr > inp_Max_ATR)
      return;
   
   // Check HTF alignment if required
   if(inp_Require_HTF_Alignment && HTF_Bias == BIAS_RANGING)
      return;
   
   // Check for BUY signal
   if((HTF_Bias == BIAS_BULLISH || !inp_Require_HTF_Alignment) &&
      (LTF_Bias == BIAS_BULLISH || !inp_Require_BOS_Or_CHoCH)) {
      
      if(CheckBuySetup()) {
         ExecuteBuyTrade();
      }
   }
   
   // Check for SELL signal
   if((HTF_Bias == BIAS_BEARISH || !inp_Require_HTF_Alignment) &&
      (LTF_Bias == BIAS_BEARISH || !inp_Require_BOS_Or_CHoCH)) {
      
      if(CheckSellSetup()) {
         ExecuteSellTrade();
      }
   }
}

//+------------------------------------------------------------------+
//| Check for BUY Setup                                               |
//+------------------------------------------------------------------+
bool CheckBuySetup() {
   // Need at least one valid bullish structure
   if(ArraySize(BullishOBs) == 0 && ArraySize(BullishFVGs) == 0)
      return false;
   
   double current_close = iClose(_Symbol, _Period, 0);
   double current_open = iOpen(_Symbol, _Period, 0);
   double current_high = iHigh(_Symbol, _Period, 0);
   double current_low = iLow(_Symbol, _Period, 0);
   
   bool in_ob_zone = false;
   bool in_fvg_zone = false;
   bool has_confirmation = false;
   
   // Check if price is in bullish OB zone
   for(int i = 0; i < ArraySize(BullishOBs); i++) {
      if(!BullishOBs[i].is_valid)
         continue;
      
      if(current_low <= BullishOBs[i].top && current_low >= BullishOBs[i].bottom) {
         in_ob_zone = true;
         BullishOBs[i].is_tested = true;
         break;
      }
   }
   
   // Check if price is in bullish FVG zone
   for(int i = 0; i < ArraySize(BullishFVGs); i++) {
      if(!BullishFVGs[i].is_valid)
         continue;
      
      if(current_low <= BullishFVGs[i].top && current_low >= BullishFVGs[i].bottom) {
         in_fvg_zone = true;
         break;
      }
   }
   
   // Check confluence requirement
   int confluence_count = 0;
   if(in_ob_zone) confluence_count++;
   if(in_fvg_zone) confluence_count++;
   
   if(confluence_count < inp_Min_Confluence_Factors && inp_Min_Confluence_Factors > 1)
      return false;
   
   if(!in_ob_zone && !in_fvg_zone)
      return false;
   
   // Check for entry confirmation
   if(inp_Confirmation_Type == CONF_REJECTION) {
      has_confirmation = IsBullishRejection();
   } else if(inp_Confirmation_Type == CONF_DISPLACEMENT) {
      has_confirmation = IsBullishDisplacement();
   } else if(inp_Confirmation_Type == CONF_CLOSE) {
      has_confirmation = (current_close > current_open);
   }
   
   return has_confirmation;
}

//+------------------------------------------------------------------+
//| Check for SELL Setup                                              |
//+------------------------------------------------------------------+
bool CheckSellSetup() {
   if(ArraySize(BearishOBs) == 0 && ArraySize(BearishFVGs) == 0)
      return false;
   
   double current_close = iClose(_Symbol, _Period, 0);
   double current_open = iOpen(_Symbol, _Period, 0);
   double current_high = iHigh(_Symbol, _Period, 0);
   double current_low = iLow(_Symbol, _Period, 0);
   
   bool in_ob_zone = false;
   bool in_fvg_zone = false;
   bool has_confirmation = false;
   
   // Check if price is in bearish OB zone
   for(int i = 0; i < ArraySize(BearishOBs); i++) {
      if(!BearishOBs[i].is_valid)
         continue;
      
      if(current_high >= BearishOBs[i].bottom && current_high <= BearishOBs[i].top) {
         in_ob_zone = true;
         BearishOBs[i].is_tested = true;
         break;
      }
   }
   
   // Check if price is in bearish FVG zone
   for(int i = 0; i < ArraySize(BearishFVGs); i++) {
      if(!BearishFVGs[i].is_valid)
         continue;
      
      if(current_high >= BearishFVGs[i].bottom && current_high <= BearishFVGs[i].top) {
         in_fvg_zone = true;
         break;
      }
   }
   
   // Check confluence
   int confluence_count = 0;
   if(in_ob_zone) confluence_count++;
   if(in_fvg_zone) confluence_count++;
   
   if(confluence_count < inp_Min_Confluence_Factors && inp_Min_Confluence_Factors > 1)
      return false;
   
   if(!in_ob_zone && !in_fvg_zone)
      return false;
   
   // Check for entry confirmation
   if(inp_Confirmation_Type == CONF_REJECTION) {
      has_confirmation = IsBearishRejection();
   } else if(inp_Confirmation_Type == CONF_DISPLACEMENT) {
      has_confirmation = IsBearishDisplacement();
   } else if(inp_Confirmation_Type == CONF_CLOSE) {
      has_confirmation = (current_close < current_open);
   }
   
   return has_confirmation;
}

//+------------------------------------------------------------------+
//| Check for Bullish Rejection Candle                               |
//+------------------------------------------------------------------+
bool IsBullishRejection() {
   double open_0 = iOpen(_Symbol, _Period, 0);
   double close_0 = iClose(_Symbol, _Period, 0);
   double high_0 = iHigh(_Symbol, _Period, 0);
   double low_0 = iLow(_Symbol, _Period, 0);
   
   if(close_0 <= open_0) // Must be bullish candle
      return false;
   
   double body = close_0 - open_0;
   double lower_wick = open_0 - low_0;
   double upper_wick = high_0 - close_0;
   double total_range = high_0 - low_0;
   
   if(total_range == 0)
      return false;
   
   // Lower wick should be significant
   double wick_ratio = lower_wick / total_range;
   
   // Close should be in upper portion
   double close_position = (close_0 - low_0) / total_range;
   
   return (wick_ratio >= inp_Min_Rejection_Wick_Ratio && close_position >= 0.5);
}

//+------------------------------------------------------------------+
//| Check for Bearish Rejection Candle                               |
//+------------------------------------------------------------------+
bool IsBearishRejection() {
   double open_0 = iOpen(_Symbol, _Period, 0);
   double close_0 = iClose(_Symbol, _Period, 0);
   double high_0 = iHigh(_Symbol, _Period, 0);
   double low_0 = iLow(_Symbol, _Period, 0);
   
   if(close_0 >= open_0) // Must be bearish candle
      return false;
   
   double body = open_0 - close_0;
   double upper_wick = high_0 - open_0;
   double lower_wick = close_0 - low_0;
   double total_range = high_0 - low_0;
   
   if(total_range == 0)
      return false;
   
   // Upper wick should be significant
   double wick_ratio = upper_wick / total_range;
   
   // Close should be in lower portion
   double close_position = (high_0 - close_0) / total_range;
   
   return (wick_ratio >= inp_Min_Rejection_Wick_Ratio && close_position >= 0.5);
}

//+------------------------------------------------------------------+
//| Check for Bullish Displacement                                    |
//+------------------------------------------------------------------+
bool IsBullishDisplacement() {
   double close_0 = iClose(_Symbol, _Period, 0);
   double close_1 = iClose(_Symbol, _Period, 1);
   
   double displacement = close_0 - close_1;
   double min_displacement = inp_Min_Displacement_Pips * _Point;
   
   return (displacement >= min_displacement);
}

//+------------------------------------------------------------------+
//| Check for Bearish Displacement                                    |
//+------------------------------------------------------------------+
bool IsBearishDisplacement() {
   double close_0 = iClose(_Symbol, _Period, 0);
   double close_1 = iClose(_Symbol, _Period, 1);
   
   double displacement = close_1 - close_0;
   double min_displacement = inp_Min_Displacement_Pips * _Point;
   
   return (displacement >= min_displacement);
}

//+------------------------------------------------------------------+
//| Execute BUY Trade                                                 |
//+------------------------------------------------------------------+
void ExecuteBuyTrade() {
   double entry_price = SymbolInfoDouble(_Symbol, SYMBOL_ASK);
   
   if(inp_Entry_On_Close) {
      entry_price = iClose(_Symbol, _Period, 0);
   } else {
      entry_price += inp_Entry_Offset_Pips * _Point;
   }
   
   // Calculate SL
   double sl_price = CalculateStopLoss(true, entry_price);
   
   // Calculate TP
   double tp_price = CalculateTakeProfit(true, entry_price, sl_price);
   
   // Validate SL distance
   double sl_distance = (entry_price - sl_price) / _Point;
   if(sl_distance < inp_Min_SL_Pips || sl_distance > inp_Max_SL_Pips) {
      Print("Invalid SL distance: ", sl_distance, " pips");
      return;
   }
   
   // Calculate lot size
   double lot_size = CalculateLotSize(entry_price, sl_price);
   
   // Place order
   MqlTradeRequest request = {};
   MqlTradeResult result = {};
   
   request.action = TRADE_ACTION_DEAL;
   request.symbol = _Symbol;
   request.volume = lot_size;
   request.type = ORDER_TYPE_BUY;
   request.price = entry_price;
   request.sl = sl_price;
   request.tp = tp_price;
   request.deviation = 10;
   request.magic = inp_Magic_Number;
   request.comment = inp_Trade_Comment;
   
   if(OrderSend(request, result)) {
      if(result.retcode == TRADE_RETCODE_DONE) {
         Print("BUY order placed successfully. Ticket: ", result.order);
         LastOrderTicket = result.order;
         TradesToday++;
         
         if(inp_Alert_On_Signal)
            Alert("SMC BUY Signal on ", _Symbol);
      } else {
         Print("OrderSend error: ", result.retcode, " - ", result.comment);
      }
   }
}

//+------------------------------------------------------------------+
//| Execute SELL Trade                                                |
//+------------------------------------------------------------------+
void ExecuteSellTrade() {
   double entry_price = SymbolInfoDouble(_Symbol, SYMBOL_BID);
   
   if(inp_Entry_On_Close) {
      entry_price = iClose(_Symbol, _Period, 0);
   } else {
      entry_price -= inp_Entry_Offset_Pips * _Point;
   }
   
   // Calculate SL
   double sl_price = CalculateStopLoss(false, entry_price);
   
   // Calculate TP
   double tp_price = CalculateTakeProfit(false, entry_price, sl_price);
   
   // Validate SL distance
   double sl_distance = (sl_price - entry_price) / _Point;
   if(sl_distance < inp_Min_SL_Pips || sl_distance > inp_Max_SL_Pips) {
      Print("Invalid SL distance: ", sl_distance, " pips");
      return;
   }
   
   // Calculate lot size
   double lot_size = CalculateLotSize(entry_price, sl_price);
   
   // Place order
   MqlTradeRequest request = {};
   MqlTradeResult result = {};
   
   request.action = TRADE_ACTION_DEAL;
   request.symbol = _Symbol;
   request.volume = lot_size;
   request.type = ORDER_TYPE_SELL;
   request.price = entry_price;
   request.sl = sl_price;
   request.tp = tp_price;
   request.deviation = 10;
   request.magic = inp_Magic_Number;
   request.comment = inp_Trade_Comment;
   
   if(OrderSend(request, result)) {
      if(result.retcode == TRADE_RETCODE_DONE) {
         Print("SELL order placed successfully. Ticket: ", result.order);
         LastOrderTicket = result.order;
         TradesToday++;
         
         if(inp_Alert_On_Signal)
            Alert("SMC SELL Signal on ", _Symbol);
      } else {
         Print("OrderSend error: ", result.retcode, " - ", result.comment);
      }
   }
}

//+------------------------------------------------------------------+
//| Calculate Stop Loss                                               |
//+------------------------------------------------------------------+
double CalculateStopLoss(bool is_buy, double entry_price) {
   double sl = 0;
   
   if(inp_SL_Type == SL_FIXED_PIPS) {
      if(is_buy)
         sl = entry_price - inp_Fixed_SL_Pips * _Point;
      else
         sl = entry_price + inp_Fixed_SL_Pips * _Point;
   }
   else if(inp_SL_Type == SL_OB_EXTREME) {
      if(is_buy && ArraySize(BullishOBs) > 0) {
         // Place SL below most recent valid bullish OB
         for(int i = 0; i < ArraySize(BullishOBs); i++) {
            if(BullishOBs[i].is_valid && BullishOBs[i].is_tested) {
               sl = BullishOBs[i].low_wick - inp_SL_Buffer_Pips * _Point;
               break;
            }
         }
      }
      else if(!is_buy && ArraySize(BearishOBs) > 0) {
         // Place SL above most recent valid bearish OB
         for(int i = 0; i < ArraySize(BearishOBs); i++) {
            if(BearishOBs[i].is_valid && BearishOBs[i].is_tested) {
               sl = BearishOBs[i].high_wick + inp_SL_Buffer_Pips * _Point;
               break;
            }
         }
      }
   }
   else if(inp_SL_Type == SL_FVG_BOUNDARY) {
      if(is_buy && ArraySize(BullishFVGs) > 0) {
         for(int i = 0; i < ArraySize(BullishFVGs); i++) {
            if(BullishFVGs[i].is_valid) {
               sl = BullishFVGs[i].bottom - inp_SL_Buffer_Pips * _Point;
               break;
            }
         }
      }
      else if(!is_buy && ArraySize(BearishFVGs) > 0) {
         for(int i = 0; i < ArraySize(BearishFVGs); i++) {
            if(BearishFVGs[i].is_valid) {
               sl = BearishFVGs[i].top + inp_SL_Buffer_Pips * _Point;
               break;
            }
         }
      }
   }
   else if(inp_SL_Type == SL_SWING_POINT) {
      if(is_buy && ArraySize(SwingLows) > 0) {
         sl = SwingLows[0].price - inp_SL_Buffer_Pips * _Point;
      }
      else if(!is_buy && ArraySize(SwingHighs) > 0) {
         sl = SwingHighs[0].price + inp_SL_Buffer_Pips * _Point;
      }
   }
   
   // Fallback to fixed SL if calculation failed
   if(sl == 0) {
      if(is_buy)
         sl = entry_price - inp_Fixed_SL_Pips * _Point;
      else
         sl = entry_price + inp_Fixed_SL_Pips * _Point;
   }
   
   return NormalizeDouble(sl, _Digits);
}

//+------------------------------------------------------------------+
//| Calculate Take Profit                                             |
//+------------------------------------------------------------------+
double CalculateTakeProfit(bool is_buy, double entry_price, double sl_price) {
   double tp = 0;
   double sl_distance = MathAbs(entry_price - sl_price);
   
   if(inp_TP_Type == TP_RISK_REWARD) {
      if(is_buy)
         tp = entry_price + (sl_distance * inp_Default_RR_Ratio);
      else
         tp = entry_price - (sl_distance * inp_Default_RR_Ratio);
   }
   else if(inp_TP_Type == TP_LIQUIDITY) {
      if(is_buy && ArraySize(SwingHighs) > 0) {
         tp = SwingHighs[0].price;
      }
      else if(!is_buy && ArraySize(SwingLows) > 0) {
         tp = SwingLows[0].price;
      }
   }
   else if(inp_TP_Type == TP_STRUCTURE) {
      // Use next major structure level
      if(is_buy && ArraySize(SwingHighs) > 0) {
         tp = SwingHighs[0].price;
      }
      else if(!is_buy && ArraySize(SwingLows) > 0) {
         tp = SwingLows[0].price;
      }
   }
   
   // Fallback to RR if no TP calculated
   if(tp == 0) {
      if(is_buy)
         tp = entry_price + (sl_distance * inp_Default_RR_Ratio);
      else
         tp = entry_price - (sl_distance * inp_Default_RR_Ratio);
   }
   
   return NormalizeDouble(tp, _Digits);
}

//+------------------------------------------------------------------+
//| Calculate Lot Size Based on Risk                                 |
//+------------------------------------------------------------------+
double CalculateLotSize(double entry_price, double sl_price) {
   if(inp_UseFixedLot)
      return NormalizeDouble(inp_FixedLotSize, 2);
   
   double account_balance = AccountInfoDouble(ACCOUNT_BALANCE);
   double risk_amount = account_balance * (inp_RiskPercent / 100.0);
   
   double sl_distance = MathAbs(entry_price - sl_price);
   double tick_value = SymbolInfoDouble(_Symbol, SYMBOL_TRADE_TICK_VALUE);
   double tick_size = SymbolInfoDouble(_Symbol, SYMBOL_TRADE_TICK_SIZE);
   
   double lot_size = risk_amount / (sl_distance / tick_size * tick_value);
   
   // Normalize and apply limits
   double min_lot = SymbolInfoDouble(_Symbol, SYMBOL_VOLUME_MIN);
   double max_lot = SymbolInfoDouble(_Symbol, SYMBOL_VOLUME_MAX);
   double lot_step = SymbolInfoDouble(_Symbol, SYMBOL_VOLUME_STEP);
   
   lot_size = MathFloor(lot_size / lot_step) * lot_step;
   lot_size = MathMax(lot_size, inp_MinLotSize);
   lot_size = MathMin(lot_size, inp_MaxLotSize);
   lot_size = MathMax(lot_size, min_lot);
   lot_size = MathMin(lot_size, max_lot);
   
   return NormalizeDouble(lot_size, 2);
}

//+------------------------------------------------------------------+
//| Manage Open Positions                                             |
//+------------------------------------------------------------------+
void ManageOpenPositions() {
   for(int i = PositionsTotal() - 1; i >= 0; i--) {
      ulong ticket = PositionGetTicket(i);
      if(ticket == 0) continue;
      
      if(PositionGetString(POSITION_SYMBOL) != _Symbol) continue;
      if(PositionGetInteger(POSITION_MAGIC) != inp_Magic_Number) continue;
      
      double open_price = PositionGetDouble(POSITION_PRICE_OPEN);
      double current_price = (PositionGetInteger(POSITION_TYPE) == POSITION_TYPE_BUY) ?
                             SymbolInfoDouble(_Symbol, SYMBOL_BID) :
                             SymbolInfoDouble(_Symbol, SYMBOL_ASK);
      double sl = PositionGetDouble(POSITION_SL);
      double tp = PositionGetDouble(POSITION_TP);
      
      bool is_buy = (PositionGetInteger(POSITION_TYPE) == POSITION_TYPE_BUY);
      double profit_pips = is_buy ? (current_price - open_price) / _Point :
                                     (open_price - current_price) / _Point;
      
      double sl_distance = MathAbs(open_price - sl) / _Point;
      double rr_achieved = (sl_distance > 0) ? profit_pips / sl_distance : 0;
      
      // Move to breakeven
      if(inp_Use_Breakeven && !PositionModified && rr_achieved >= inp_Breakeven_At_RR) {
         double new_sl = open_price + (is_buy ? 1 : -1) * inp_Breakeven_Profit_Pips * _Point;
         ModifyPosition(ticket, new_sl, tp);
         PositionModified = true;
      }
      
      // Trailing stop
      if(inp_Use_Trailing_Stop && rr_achieved >= inp_Trail_After_RR) {
         double trail_distance = inp_Trail_Distance_Pips * _Point;
         double new_sl;
         
         if(is_buy) {
            new_sl = current_price - trail_distance;
            if(new_sl > sl + inp_Trail_Step_Pips * _Point) {
               ModifyPosition(ticket, new_sl, tp);
            }
         } else {
            new_sl = current_price + trail_distance;
            if(new_sl < sl - inp_Trail_Step_Pips * _Point) {
               ModifyPosition(ticket, new_sl, tp);
            }
         }
      }
      
      // Partial close at TP1
      if(inp_UseMultipleTPs && rr_achieved >= inp_TP1_RR) {
         double current_volume = PositionGetDouble(POSITION_VOLUME);
         double close_volume = NormalizeDouble(current_volume * (inp_TP1_Percent / 100.0), 2);
         
         if(close_volume >= SymbolInfoDouble(_Symbol, SYMBOL_VOLUME_MIN)) {
            ClosePartialPosition(ticket, close_volume);
         }
      }
   }
}

//+------------------------------------------------------------------+
//| Modify Position SL/TP                                             |
//+------------------------------------------------------------------+
bool ModifyPosition(ulong ticket, double new_sl, double new_tp) {
   MqlTradeRequest request = {};
   MqlTradeResult result = {};
   
   request.action = TRADE_ACTION_SLTP;
   request.position = ticket;
   request.symbol = _Symbol;
   request.sl = NormalizeDouble(new_sl, _Digits);
   request.tp = NormalizeDouble(new_tp, _Digits);
   
   if(OrderSend(request, result)) {
      if(result.retcode == TRADE_RETCODE_DONE) {
         Print("Position modified successfully. Ticket: ", ticket);
         return true;
      }
   }
   
   Print("ModifyPosition error: ", result.retcode);
   return false;
}

//+------------------------------------------------------------------+
//| Close Partial Position                                            |
//+------------------------------------------------------------------+
bool ClosePartialPosition(ulong ticket, double volume) {
   MqlTradeRequest request = {};
   MqlTradeResult result = {};
   
   request.action = TRADE_ACTION_DEAL;
   request.position = ticket;
   request.symbol = _Symbol;
   request.volume = volume;
   request.type = (PositionGetInteger(POSITION_TYPE) == POSITION_TYPE_BUY) ? 
                  ORDER_TYPE_SELL : ORDER_TYPE_BUY;
   request.price = (PositionGetInteger(POSITION_TYPE) == POSITION_TYPE_BUY) ?
                   SymbolInfoDouble(_Symbol, SYMBOL_BID) :
                   SymbolInfoDouble(_Symbol, SYMBOL_ASK);
   request.deviation = 10;
   request.magic = inp_Magic_Number;
   
   if(OrderSend(request, result)) {
      if(result.retcode == TRADE_RETCODE_DONE) {
         Print("Partial close successful. Volume closed: ", volume);
         return true;
      }
   }
   
   return false;
}

//+------------------------------------------------------------------+
//| Draw Order Block on Chart                                         |
//+------------------------------------------------------------------+
void DrawOrderBlock(const OrderBlock &ob) {
   string name = "SMC_OB_" + TimeToString(ob.time, TIME_DATE|TIME_SECONDS);
   
   color ob_color = ob.is_bullish ? clrDodgerBlue : clrCrimson;
   
   ObjectCreate(0, name, OBJ_RECTANGLE, 0, ob.time, ob.top, 
                TimeCurrent() + PeriodSeconds(_Period) * 50, ob.bottom);
   ObjectSetInteger(0, name, OBJPROP_COLOR, ob_color);
   ObjectSetInteger(0, name, OBJPROP_STYLE, STYLE_SOLID);
   ObjectSetInteger(0, name, OBJPROP_WIDTH, 1);
   ObjectSetInteger(0, name, OBJPROP_BACK, true);
   ObjectSetInteger(0, name, OBJPROP_FILL, true);
   ObjectSetInteger(0, name, OBJPROP_SELECTABLE, false);
}

//+------------------------------------------------------------------+
//| Draw Fair Value Gap on Chart                                      |
//+------------------------------------------------------------------+
void DrawFVG(const FairValueGap &fvg) {
   string name = "SMC_FVG_" + TimeToString(fvg.time, TIME_DATE|TIME_SECONDS);
   
   color fvg_color = fvg.is_bullish ? clrLightBlue : clrLightPink;
   
   ObjectCreate(0, name, OBJ_RECTANGLE, 0, fvg.time, fvg.top,
                TimeCurrent() + PeriodSeconds(_Period) * 30, fvg.bottom);
   ObjectSetInteger(0, name, OBJPROP_COLOR, fvg_color);
   ObjectSetInteger(0, name, OBJPROP_STYLE, STYLE_DOT);
   ObjectSetInteger(0, name, OBJPROP_WIDTH, 1);
   ObjectSetInteger(0, name, OBJPROP_BACK, true);
   ObjectSetInteger(0, name, OBJPROP_FILL, true);
   ObjectSetInteger(0, name, OBJPROP_SELECTABLE, false);
}

//+------------------------------------------------------------------+
//| Update Info Panel                                                 |
//+------------------------------------------------------------------+
void UpdateInfoPanel() {
   string info = "\n";
   info += "═══════════════════════════════\n";
   info += "    ADVANCED SMC EA v1.0\n";
   info += "═══════════════════════════════\n";
   info += "HTF Bias: " + EnumToString(HTF_Bias) + "\n";
   info += "LTF Bias: " + EnumToString(LTF_Bias) + "\n";
   info += "---\n";
   info += "Bullish OBs: " + IntegerToString(ArraySize(BullishOBs)) + "\n";
   info += "Bearish OBs: " + IntegerToString(ArraySize(BearishOBs)) + "\n";
   info += "Bullish FVGs: " + IntegerToString(ArraySize(BullishFVGs)) + "\n";
   info += "Bearish FVGs: " + IntegerToString(ArraySize(BearishFVGs)) + "\n";
   info += "---\n";
   info += "Trades Today: " + IntegerToString(TradesToday) + "/" + 
           IntegerToString(inp_MaxDailyTrades) + "\n";
   info += "Open Positions: " + IntegerToString(PositionsTotal()) + "\n";
   info += "ATR: " + DoubleToString(GetATR() / _Point, 1) + " pips\n";
   info += "Spread: " + DoubleToString((SymbolInfoDouble(_Symbol, SYMBOL_ASK) - 
           SymbolInfoDouble(_Symbol, SYMBOL_BID)) / _Point, 1) + " pips\n";
   info += "═══════════════════════════════\n";
   
   Comment(info);
}
//+------------------------------------------------------------------+
