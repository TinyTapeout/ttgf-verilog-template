; uart_rx: serial receiver on pin0. 8 clocks per bit, 8 data bits.
; Baud rate = clock / 8. Each received byte is pushed to the host.
.program uart_rx
.config lsb                  ; pin0 stays an input; UART sends the low bit first

start:
    jmp pin start            ; spin here while the line is high (idle)
    set x, 7         [7]     ; start bit seen: 8 bits to read...
    nop              [1]     ; ...and wait until the middle of the first one
bitloop:
    in pins          [6]     ; sample a bit (the 8th "in" pushes the byte)
    jmp x-- bitloop
    jmp start
