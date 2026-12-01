; spi_tx: SPI transmitter (mode 0, high bit first). Data on pin0, clock on pin1.
; 4 clocks per bit: data changes while the clock is low, the receiver samples as it rises.
.program spi_tx
.config pin0 pin1
.init   set pins, 0          ; clock and data rest low

bitloop:
    out pins     side 0 [1]  ; clock low, next data bit out (waits here when out of data)
    jmp bitloop  side 1 [1]  ; clock high
