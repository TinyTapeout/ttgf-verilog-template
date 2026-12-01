; uart_tx: serial transmitter on pin0. 8 clocks per bit, 8 data bits, 1 stop bit.
; Baud rate = clock / 8, so 921.6 kHz gives 115200 baud.
; Each byte written by the host is sent as one frame.
.program uart_tx
.config pin0 lsb             ; drive pin0; UART sends the low bit first

start:
    pull                     ; wait for a byte (the line idles high meanwhile)
    set pin0, 0      [6]     ; start bit: 7 clocks here + 1 for the next instruction
    set x, 7                 ; 8 data bits to go
bitloop:
    out pins         [6]     ; next data bit on pin0
    jmp x-- bitloop          ; 8 clocks per bit in total
    set pin0, 1              ; stop bit
    jmp start        [5]     ; hold it for the rest of the bit time
