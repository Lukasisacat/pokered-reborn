; Wait approximately one VBlank-length interval.
; 18 ticks at 16,384 Hz = about 1.099 ms.
WaitVBlankDuration::
        xor a
        ldh [rTIMA], a
        ldh [rIF], a
        ld a, TAC_START | TAC_16KHZ
        ldh [rTAC], a

.wait
        ldh a, [rTIMA]
        cp 18
        jr c, .wait

        xor a
        ldh [rTAC], a
        ret

; Timer interrupt vector handler.
Timer::
        reti
