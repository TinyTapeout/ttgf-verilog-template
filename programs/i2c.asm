; i2c: I2C master byte engine. SDA on pin0, SCL on pin1, both open-drain (add pull-ups).
; 12 clocks per bit, so 1.2 MHz gives a 100 kHz bus.
;
; For every byte on the bus the host writes two bytes:
;   1. the data byte (0xFF to read: it releases SDA so the device can drive it)
;   2. an ACK-control byte: top bit 1 = release SDA in the ACK slot, 0 = pull it low (ACK)
; and gets two back:
;   1. the byte seen on the bus
;   2. a byte whose bit 0 is the ACK level (0 = acknowledged)
; START and STOP are single instructions the host executes while this program waits at "pull".
.program i2c
.config opendrain

start:
    pull                     ; wait for a byte; SCL stays low
    set x, 8                 ; 8 data bits plus the ACK slot
bitloop:
    out pins          [3]    ; put the next bit on SDA (the 9th one comes from the ACK-control byte)
    in pins    side 1 [3]    ; SCL high, sample SDA (the 8th sample pushes the data byte)
    jmp x-- bitloop side 0 [3] ; SCL low
    push                     ; push the ACK bit
    jmp start
