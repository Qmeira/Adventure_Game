# ⚔️ FPGA Adventure: DMC x Monster Hunter Edition

A complex hierarchical State Machine implemented in **SystemVerilog**. This project features a dual-core FSM architecture where world navigation and quest progression run in parallel.

## 🎮 Game Features
* **Three Narrative Paths:** Choose to serve Vergil, assist Dante, or learn the Dragon Tongue via the Trish/Wyverian questline.
* **Inventory Management:** Dynamic item swapping (e.g., losing a sword to gain a pet).
* **Automated Ending Detection:** The system detects your inventory state to trigger unique terminal endings.

## 🛠 Hardware Architecture
* **`room_fsm.sv`:** Moore FSM handling 17 unique states (rooms and endings).
* **`inventory_fsm.sv`:** Sequential logic managing 9 item flags and active quest tracking.
* **`adventure_game.sv`:** Top-level wrapper module.
* **`game_pkg.sv`:** Centralized package for type-safe state definitions.

## 🚀 Simulation Instructions
1. Compile all `.sv` files in Questasim/Modelsim.
2. Load the `tb_adventure_game` testbench.
3. Run `run -all` to witness the automated speedrun of every ending.