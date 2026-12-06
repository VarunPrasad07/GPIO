# 8-bit GPIO Controller (Verilog)

Memory-mapped 8-bit general-purpose I/O block with per-pin direction control, verified with a class-based SystemVerilog testbench.

<p align="center"><img src="gpio8.svg" alt="Synthesized schematic" width="85%"></p>

## Features
- Per-pin direction register (`1` = output)
- Output data register driving `gpio_out` / `gpio_oe`
- Input register that samples `gpio_in` every clock
- Simple register bus: `addr`, `wr_en`, `wdata`, `rdata`

## Interface
| Signal | Dir | Width | Description |
|---|---|---|---|
| `clk` | in | 1 | System clock |
| `rst` | in | 1 | Async active-high reset |
| `wr_en` | in | 1 | Register write enable |
| `addr` | in | 2 | Register address |
| `wdata` | in | 8 | Write data |
| `gpio_in` | in | 8 | Pad inputs |
| `gpio_out` | out | 8 | Pad output values |
| `gpio_oe` | out | 8 | Output enable per pin |
| `rdata` | out | 8 | Read data |

## Verification
Class-based SystemVerilog testbench: **generator → driver → DUT → monitor → scoreboard**, connected through an interface and mailboxes, wrapped in an environment class. The scoreboard compares DUT output against a reference model and reports pass/fail.

**Register map**

| addr | Register | Access |
|---|---|---|
| `00` | DIR | R/W |
| `01` | OUT | R/W |
| `10` | IN | R |

## How to run
```bash
verilator --binary --timing --top-module tb -Wno-fatal gpio8.v gpio_if.sv transaction.sv generator.sv driver.sv monitor.sv scoreboard.sv environment.sv tb.sv
./obj_dir/Vtb
gtkwave gpio8.vcd
```

## Files
```
driver.sv
environment.sv
generator.sv
gpio8.svg
gpio8.v
gpio_if.sv
monitor.sv
scoreboard.sv
tb.sv
transaction.sv
```

## Tools
Verilog / SystemVerilog · Verilator · Icarus Verilog · Yosys · GTKWave

---
Author: **Varun Prasad S** · [GitHub](https://github.com/VarunPrasad07) · [LinkedIn](https://www.linkedin.com/in/varunprasad07/)
