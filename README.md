# APB_UVM


Universal Verification Methodology (UVM) based verification environment for the AMBA **Advanced Peripheral Bus (APB)** protocol.

## 🚀 Overview

This project implements a **UVM testbench** for verifying designs based on the **APB protocol**, using SystemVerilog and the standardized UVM verification methodology. The environment stimulates an APB design under test (DUT) with a variety of read/write test sequences and checks responses to ensure correct implementation of the protocol. 
APB (Advanced Peripheral Bus) is part of the **AMBA** protocol family and is commonly used in system-on-chip (SoC) designs to interface low-bandwidth peripherals. 


## ⚙️ Features

- ⭐ **Full UVM Testbench** — Includes sequencer, drivers, monitors, agents, transactions, and scoreboard.
- 📊 **Multiple Test Sequences** — Supports simple read/write, burst, and back-to-back transfers.
- 💡 **Coverage Support** — Modular coverage tasks to ensure functional coverage goals.

## 🛠️ Getting Started

### Requirements

To compile and simulate this project, you will need:

- SystemVerilog-capable simulator (e.g., **QuestaSim**, **VCS**, **Xcelium**, **Riviera-Pro**)
- UVM library (Accellera UVM 1.x or compatible)

