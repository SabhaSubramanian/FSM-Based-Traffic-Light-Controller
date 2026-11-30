# FSM-Based-Traffic-Light-Controller

A four-way traffic light controller designed using Verilog HDL and implemented as a Finite State Machine (FSM) in Quartus II.

Design Approach

The controller uses a sequential FSM approach, where traffic signals are operated in a predefined sequence. Opposite directions (North–South and East–West) are controlled in pairs.

Each direction has four signal indications:

00 – Red

01 – Yellow

10 – Straight + Left

11 – Right

A counter-based timing mechanism determines how long the controller remains in each state. Once the specified duration is completed, the FSM automatically transitions to the next state.
