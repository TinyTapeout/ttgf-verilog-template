![](../../workflows/gds/badge.svg) ![](../../workflows/docs/badge.svg) ![](../../workflows/test/badge.svg) ![](../../workflows/fpga/badge.svg)

# piolite: a programmable protocol engine for Tiny Tapeout

One small state machine, in the style of the RP2040/RP2350 PIO block, that runs an
8-instruction program loaded from outside. The same chip can be a UART transmitter, a UART
receiver, a WS2812 LED driver, an SPI transmitter or an I2C master.

- [Datasheet: instruction set, host interface, pinout](docs/info.md)
- [Writing programs: the assembly language](programs/README.md)

## Try it

### 1. Python simulator (needs only Python 3)

    python3 tools/pysim.py programs/blink.asm
    python3 tools/pysim.py programs/uart_tx.asm --text Hi
    python3 tools/pysim.py programs/uart_rx.asm --uart-in 0x55 0xA3
    python3 tools/pysim.py programs/ws2812.asm --tx 0xFF 0x00 0x80 --clocks 320

It prints the assembled program and draws the two pins, one character per clock.
Add `--vcd out.vcd` to get a waveform file.

### 2. The real Verilog in a simulator (Icarus Verilog + cocotb)

    cd test
    pip install -r requirements.txt
    make -B                                  # all tests

    make -B COCOTB_TEST_MODULES=play PROGRAM=../programs/uart_tx.asm TEXT=Hi

The second form runs any program and prints the same picture as the Python simulator,
this time from the Verilog. Every signal is also saved to `test/tb.fst` (open it with
Surfer or GTKWave). The tests run the Python model next to the Verilog and compare the
two on every clock.

Opening the repository in a GitHub Codespace gives you these tools already installed.

### 3. On an FPGA

See [fpga/README.md](fpga/README.md) for the Digilent Cmod A7.

### 4. On GitHub

Every push runs three workflows: `test` (the tests above), `gds` (builds the chip layout,
then reruns the tests on the result) and `docs`.

## Layout

| Path | Contents |
|---|---|
| `src/project.v`, `src/piolite.v` | The chip |
| `programs/` | Demo programs in assembly |
| `tools/` | Assembler, Python model, host driver, Python simulator |
| `test/` | cocotb tests and the playground |
| `fpga/` | Cmod A7 harness, serial bridge and PC-side driver |

## What is Tiny Tapeout?

Tiny Tapeout is an educational project that makes it easier and cheaper to get digital
and analog designs manufactured on a real chip. See https://tinytapeout.com.
