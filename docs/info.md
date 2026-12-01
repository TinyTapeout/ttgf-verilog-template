## How it works

piolite is a single state machine in the style of the RP2040/RP2350 PIO block, cut down to fit one
tile. It runs a program of up to 8 twelve-bit instructions that the host loads over the pins, so the
same silicon can be a UART transmitter, a UART receiver, a WS2812 driver or an I2C master. It executes
one instruction per clock; the clock frequency sets the bit rate.

The dialect is its own and is not binary compatible with real PIO. All storage is flip-flops.

### Instruction word

`[11:9] delay` (extra clocks after the instruction), `[8] side-set enable`, `[7] side-set value` (drives PIN1), `[6:0] op`.

| op | Instruction | Effect |
|---|---|---|
| `0ccaaaa` | `jmp cond, addr` | cond: 0 always, 1 `!x`, 2 `x--` (taken if X is non-zero, X decrements), 3 `pin` (PIN0 high). Only the low 3 address bits are used |
| `100vvvv` | `set x, v` | 4-bit scratch counter |
| `101vvvv` | `set cfg, v` | bit 0 drive PIN0, bit 1 drive PIN1, bit 2 open-drain, bit 3 shift LSB first |
| `110mmvv` | `set pins` | for each of PIN1, PIN0: if m then pin = v. `mm = 00` is a no-op |
| `111x000` | `out pins` | PIN0 = next bit of the output shift register (OSR) |
| `111x001` | `out x` | X = next bit of the OSR |
| `111x010` | `in pins` | shift PIN0 into the input shift register (ISR); every 8th `in` pushes the ISR |
| `111x011` | `pull` | wait until the OSR holds a fresh byte from the TX FIFO |
| `111x100` | `push` | push the ISR now |

`out` refills the 8-bit OSR from the TX FIFO when it is empty and stalls while the FIFO is empty.
Side-set applies even while an instruction is stalled.

### Host interface

| Pin | Function |
|---|---|
| `ui[7:0]` | Byte from the host: TX data, program byte, instruction or command |
| `uo[7:0]` | MODE 0: RX holding register. Other modes: status `{overrun, rx_valid, tx_fifo_empty, stalled, 0, pc[2:0]}` |
| `uio[0]`, `uio[1]` | PIN0, PIN1 |
| `uio[2]` | WR strobe |
| `uio[4:3]` | MODE |
| `uio[5]` | TX_TAKEN (out) |
| `uio[6]` | RX_VALID (out) |
| `uio[7]` | RUN |

Change MODE and `ui` only while WR is low, and hold them until WR is low again. Keep WR high for at
least five clocks and low for at least three.

- **MODE 0, transmit data.** Put the byte on `ui`, raise WR, wait for TX_TAKEN, drop WR, wait for
  TX_TAKEN to fall. The byte goes into a 4-byte FIFO; TX_TAKEN waits while the FIFO is full.
- **MODE 1 / MODE 2, load (RUN low).** A WR pulse in MODE 1 writes `ui` to the low byte of the program
  word at the program counter. A WR pulse in MODE 2 writes `ui[3:0]` to the high nibble and advances
  the program counter.
- **MODE 3, `ui[7] = 0`, execute.** A WR pulse runs `ui[6:0]` as an instruction with no delay and no
  side-set. Works whether RUN is high or low.
- **MODE 3, `ui[7] = 1`, command.** `ui[0]` releases the RX holding register (clears RX_VALID),
  `ui[1]` clears the overrun flag, `ui[2]` flushes the TX FIFO and the OSR.
- **Receive.** A push copies the ISR into the holding register and raises RX_VALID. Read `uo` in
  MODE 0, then send command `0x81`. A push while RX_VALID is still high is dropped and sets overrun.

### Programs

Program words in hex, loaded from address 0, with the config instruction to execute before RUN.
One program is loaded at a time; the longest is 7 words.

| Program | Words | Config | Clock |
|---|---|---|---|
| UART TX on PIN0 | `073 C64 047 C70 023 065 A00` | `0x59` | 8 x baud |
| UART RX on PIN0 | `030 E47 260 C72 023 000` | `0x58` | 8 x baud |
| WS2812 on PIN1 | `771 593 580 500` | `0x52` (after `0x68` to set PIN1 low) | 8 MHz |
| I2C master, SDA PIN0, SCL PIN1 | `073 048 670 7F2 722 074 000` | `0x54` | 12 x SCL rate |
| SPI transmit, data PIN0, clock PIN1 | `370 380` | `0x53` (after `0x6C` to set both pins low) | 4 x bit rate |
| Square wave on PIN1 | `FE0 F00` | `0x52` | 16 x frequency |

The I2C program moves one bus byte per two host bytes: the data byte (`0xFF` to read), then an
ACK-control byte whose top bit is the level driven in the ACK slot (`0xFF` release, `0x00` acknowledge).
It pushes twice: the byte seen on the bus, then a byte whose bit 0 is the ACK level. Read and release
the first before sending the ACK-control byte. START and STOP are executed by the host while the
state machine is parked on `pull` (status `stalled` set, pc 0): START is `0x64` then `0x68`; STOP is
`0x64`, `0x6A`, `0x65`.

## How to test

1. Hold RUN low, pulse reset, and set the clock for the program (see the table above).
2. In MODE 3 execute `0x00` (`jmp 0`). The status byte on `uo` should read pc 0.
3. Load the program: for each word, MODE 1 with the low byte and pulse WR, then MODE 2 with the high
   nibble and pulse WR. The pc in the status byte counts the words.
4. In MODE 3 execute `0x00` again, then the config instruction.
5. Raise RUN.
6. UART TX: send bytes in MODE 0 and watch PIN0. UART RX: drive PIN0, wait for RX_VALID, read `uo`,
   send command `0x81`. WS2812: send three bytes per LED (green, red, blue). I2C: see above.

The programs are kept as assembly in `programs/` and assembled with `tools/piolite_asm.py`. The
`PinHost` class in `tools/piolite_host.py` performs exactly these steps and is the reference for a
real driver; the cocotb tests in `test/test.py` use it for every program.

## External hardware

None is required for a loopback check. Optional: a USB-UART adapter on PIN0, a WS2812 LED strip on
PIN1, or an I2C device with pull-up resistors on PIN0 (SDA) and PIN1 (SCL).
