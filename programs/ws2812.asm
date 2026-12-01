; ws2812: driver for WS2812 ("NeoPixel") LEDs on pin1.
; A bit is 10 clocks long, so the clock must be 8 MHz for the 800 kHz the LEDs expect.
; A 0 is high for T1 clocks; a 1 is high for T1 + T2 clocks.
; The host sends three bytes per LED: green, red, blue.
.program ws2812
.define T1 3
.define T2 3
.define T3 4
.config pin1                 ; drive pin1, high bit first
.init   set pin1, 0          ; the line rests low

bitloop:
    out x          side 0 [T3 - 1]   ; low tail of the previous bit; waits here when out of data
    jmp !x do_zero side 1 [T1 - 1]   ; every bit starts high
    jmp bitloop    side 1 [T2 - 1]   ; a 1 stays high longer
do_zero:
    jmp bitloop    side 0 [T2 - 1]   ; a 0 goes low early
