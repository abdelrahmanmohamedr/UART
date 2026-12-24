# UART — Full-Duplex TX/RX with FIFO Buffering and UVM Verification

A parameterizable UART transceiver (8 data bits, 1 start bit, 1 stop bit) written in
Verilog, with a full UVM verification environment for the TX, RX, and full-duplex
(top-level) configurations. Both the TX and RX sides are buffered by a 16-deep,
8-bit-wide FIFO, and each direction has its own programmable baud generator
(default 115200 baud, 16x oversampling). Every DUT output is checked in simulation
against a cycle-accurate golden reference model, complemented by functional
coverage and SystemVerilog assertions.

The original specification is available in [`docs/UART.pdf`](docs/UART.pdf).

## Architecture

The top-level FULL configuration connects the TX serial output to the RX serial
input, exercising both directions together. Each sub-block is also verified
standalone through its own UVM environment.

```mermaid
flowchart LR
    DIN[data_in 8-bit] --> TXTX[TX FIFO\n16 x 8]
    TXTX -->|parallel_data| TX[UART_TX\nFSM: IDLE/START/DATA/STOP]
    TX -->|tx_out serial| RX[UART_RX\nFSM: IDLE/START/DATA/STOP]
    RX -->|rx_out| RXTX[RX FIFO\n16 x 8]
    RXTX --> DOUT[data_out 8-bit]

    BGT[baud_generator\n115200 baud] -->|BCLK| TX
    BGT -->|BCLK| TXTX
    BGR[baud_generator\n115200 baud] -->|BCLK_RX| RX
    BGR -->|BCLK_RX| RXTX
```

- **UART_TX** — FSM serializer (IDLE → START → DATA → STOP); each bit lasts 16
  baud-clock cycles; drives `tx_done` when a frame completes.
- **UART_RX** — FSM deserializer; detects the start bit, samples each data bit
  after 16 baud-clock cycles, and pulses `rx_done` after the stop bit.
- **FIFO** (`FIFO_DEPTH=16`, `FIFO_WIDTH=8`) — decouples the system clock from the
  baud clock on both the TX (write side) and RX (read side), with `full`/`empty`
  status flags.
- **baud_generator** — divides the UART clock down to the baud tick `BCLK`
  (default baud rate 115200, divisor derived from `UART_CLK_FREQ`).

## Repository Structure

```
UART/
├── rtl/                    # Synthesizable design (Verilog)
│   ├── UART_TX.v
│   ├── UART_RX.v
│   ├── FIFO.v
│   └── baud_generator.v
├── tb/                     # Verification (SystemVerilog / UVM)
│   ├── UART_interface.sv   # Shared interface (DUT + golden reference signals)
│   ├── reference/          # Golden reference models of TX, RX, and FIFO
│   ├── RX/                 # RX UVM environment (agent, sequences, scoreboard,
│   │                       #   coverage, assertions, design wrapper, top module)
│   ├── TX/                 # TX UVM environment (4 sequences: MAIN, NO_READ,
│   │                       #   NO_WRITE, NO_WRITE_READ)
│   └── FULL/               # Full-duplex UVM environment (TX + RX agents)
├── sim/                    # ModelSim/QuestaSim scripts and compile file lists
│   ├── TX_do.do
│   ├── RX_do.do
│   ├── FULL_do.do
│   └── *_src_files.list
├── constraints/            # FPGA constraints
│   └── Constraints_basys3.xdc
└── docs/
    └── UART.pdf            # Project specification
```

## Tools

- **ModelSim / QuestaSim** — simulation scripts (`.do`) use `vlib`/`vlog`/`vsim`
  with the simulator's built-in UVM and coverage (`+cover`, `.ucdb` output).
- **SystemVerilog UVM** — verification methodology (agents, sequences, scoreboards,
  functional coverage, `bind`-ed SVA assertions).
- **Xilinx Vivado** — target FPGA flow (Basys 3 board constraints in
  `constraints/Constraints_basys3.xdc`).

## How to Simulate

Run each script from the `sim/` directory (the file lists use paths relative to
it, and the `work` library is created there):

```tcl
cd sim
vsim
do RX_do.do     # RX environment (UART_top_RX)
do TX_do.do     # TX environment (UART_top_TX)
do FULL_do.do   # Full-duplex environment (UART_top_FULL)
```

Each script compiles its matching `*_src_files.list` with coverage enabled,
elaborates the corresponding top module with UVM and `+acc` visibility, adds the
interface waves, runs the test, and saves a coverage database (`*.ucdb`).

## Verification Environment

Three UVM top modules (`UART_top_RX`, `UART_top_TX`, `UART_top_FULL`), each
combining a design wrapper, a golden reference model, and bound assertions over a
shared `UART_interface`:

- **Scoreboards** compare DUT outputs (`data_out`, `rx_done`, `rx_out`, FIFO
  `full`/`empty`, and the TX-side equivalents) against the golden reference models
  sample-by-sample using `===`, counting correct/wrong cases and reporting
  mismatches with `uvm_error`.
- **Functional coverage** covergroups on read/write enables, `full`, `empty`,
  and `rx_done`/`tx_done`, with cross coverage between enables and status flags.
- **Assertions (SVA)** bound into the design check the frame protocol timing —
  start-bit duration, per-bit sampling period, stop-bit timing, reset behavior
  (idle outputs, FIFO empty), and the `rx_done`/write-enable handshake.
- **Sequences** drive normal traffic plus corner cases: FIFO never read
  (`NO_READ`), never written (`NO_WRITE`), and written-without-read
  (`NO_WRITE_READ`) to exercise `full` and `empty` conditions.
