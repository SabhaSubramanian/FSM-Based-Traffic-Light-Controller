# FSM-Based-Traffic-Light-Controller

A four-way traffic light controller designed using Verilog HDL and implemented as a Finite State Machine (FSM) in Quartus II.

**Design Approach**
The controller uses a sequential FSM approach, where traffic signals are operated in a predefined sequence. Opposite directions (North–South and East–West) are controlled in pairs.
Each direction has four signal indications:
00 – Red
01 – Yellow
10 – Straight + Left
11 – Right
A counter-based timing mechanism determines how long the controller remains in each state. Once the specified duration is completed, the FSM automatically transitions to the next state.

**FSM States**
The controller consists of 10 states:
**State          Operation**
EW_Red         All directions Red; North–South phase is about to begin
NS_Straight    North and South Straight + Left
NS_Yellow1     North and South Yellow
NS_Right       North and South Protected Right Turn
NS_Yellow2     North and South Yellow
NS_Red         All directions Red; East–West phase is about to begin
EW_Straight    East and West Straight + Left
EW_Yellow1     East and West Yellow
EW_Right       East and West Protected Right Turn
EW_Yellow2     East and West Yellow

An all-red interval is provided between the two directional phases to allow pedestrians to cross safely and give the intersection time to clear before the next phase begins.
