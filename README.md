# Pedestrian Crossing Controller (VHDL, FPGA)

A pedestrian crossing controller built as a **Moore finite state machine** in VHDL and implemented on a **Xilinx Nexys 3** FPGA board. The road stays green until a pedestrian flips a request switch, then the lights run through a full stop, walk, and clear sequence before returning to green.

Built for ENGG\*2410 Digital Design Laboratory (Lab 7: Finite State Machines) at the University of Guelph.

## How it works

The controller has four states. Every transition after the request happens on a slow clock pulse (`TICK`) so the changes are visible on the board.

| State | Duration | Road | Pedestrian | State code |
|---|---|---|---|---|
| `ROAD_GREEN` | Until `REQ = '1'` | Green | Do not walk | 1 |
| `ROAD_AMBER` | 1 tick | Amber | Do not walk | 2 |
| `WALK_ON` | 1 tick | Red | Walk | 3 |
| `WALK_CLEAR` | 1 tick | Red | Do not walk | 4 |

After `WALK_CLEAR`, the machine returns to `ROAD_GREEN`.

## Design

The design is split into three modules joined in a structural top-level wrapper:

- **Clock divider:** counts the 100 MHz board clock with a 26-bit counter and uses one bit as a slow `TICK` to drive the FSM. With bit 25, each state lasts roughly 0.67 seconds. Using a lower bit makes the states change faster.
- **FSM controller:** written in the standard two-process style (a clocked state register with asynchronous reset, plus combinational next-state and output logic). It uses an enumerated state type and a default next-state assignment to avoid inferred latches.
- **Seven-segment decoder:** reused from an earlier lab to show the current state code (1 to 4) on the board's display.
- **Top-level wrapper:** instantiates all three modules and connects the signals.

### Why Moore?

The outputs depend only on the current state, not on the inputs, so they stay stable and glitch-free between clock pulses. This also matches the lab's requirement of a fixed output pattern for each phase.

## Inputs and outputs

| Signal | Direction | Description | Board mapping |
|---|---|---|---|
| `CLK` | Input | 100 MHz system clock | Board clock |
| `REQ` | Input | Pedestrian request | Slide switch (SW0) |
| `RST` | Input | Asynchronous reset to `ROAD_GREEN` | Button (BTNU) |
| `LEDS[4:0]` | Output | Lamps in the order Do-not-walk, Walk, Red, Amber, Green | LD4 to LD0 |
| `STATE[3:0]` | Output | State code, 0001 to 0100 | To the seven-segment decoder |
| `SEG[6:0]` | Output | Seven-segment cathodes | Board display |

## Repository contents

- `clock_divider.vhd`: clock divider
- `fsm_controller.vhd`: state machine
- `seven_seg_decoder.vhd`: seven-segment decoder
- `top_level.vhd`: top-level wrapper
- `*.ucf`: pin constraints for the Nexys 3

## How to run

1. Create a new project in the Xilinx tools targeting the Nexys 3 and add all the `.vhd` files and the `.ucf` file.
2. Set `top_level` as the top module.
3. Synthesize, implement, and generate the programming file.
4. Program the board.
5. Leave the switch down and the road stays green (display shows 1). Flip `REQ` up to run the sequence (display shows 2, 3, 4) and return to green. Press BTNU to reset at any time.

## What I learned

- Turning a written specification into a state diagram and then into VHDL
- The difference between Moore and Mealy machines and when to use each
- Dividing a fast clock down to a visible rate
- Avoiding inferred latches with default assignments
- Connecting separate modules with a structural top-level design
