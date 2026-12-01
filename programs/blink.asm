; blink: a square wave on pin1. The smallest useful program.
; Each instruction takes 1 clock plus its [delay], so one full period is 16 clocks.
.program blink
.config pin1                 ; drive pin1 as an output

loop:
    nop        side 1 [7]    ; pin1 high, wait 7 more clocks
    jmp loop   side 0 [7]    ; pin1 low,  wait 7 more clocks
