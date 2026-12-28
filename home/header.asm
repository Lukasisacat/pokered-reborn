; Unused reset vectors hold the interrupt wrapper.

SECTION "InterruptWrapper", ROM0[$0000]

; Called by the hardware interrupt vectors. Save the interrupted WRAM and ROM
; bank, run the handler with WRAM bank 1 selected, then restore both banks.
InterruptWrapper:
	push af
	push bc
	push de
	ldh a, [rWBK]
	ld b, a
	ldh a, [hLoadedROMBank]
	ld c, a
	xor a
	ldh [rWBK], a
	ld de, .ret
	push de
	jp hl
.ret
	ld a, b
	ldh [rWBK], a
	ld a, c
	ldh [hLoadedROMBank], a
	ld [rROMB], a
	pop de
	pop bc
	pop af
	pop hl
	reti

	ds $40 - @, 0 ; pad to the first hardware interrupt vector


; Game Boy hardware interrupts

SECTION "vblank", ROM0[$0040]
	push hl
	ld hl, VBlank
	jp InterruptWrapper

	ds $48 - @, 0 ; unused

SECTION "lcd", ROM0[$0048]
	push hl
	ld hl, _GbcPrepareVBlank
	jp InterruptWrapper

	ds $50 - @, 0 ; unused

SECTION "timer", ROM0[$0050]
	push hl
	ld hl, Timer
	jp InterruptWrapper

	ds $58 - @, 0 ; unused

SECTION "serial", ROM0[$0058]
	push hl
	ld hl, Serial
	jp InterruptWrapper

	ds $60 - @, 0 ; unused

SECTION "joypad", ROM0[$0060]
	reti


SECTION "Header", ROM0[$0100]

Start::
; Nintendo requires all Game Boy ROMs to begin with a nop ($00) and a jp ($C3)
; to the starting address.
	nop
	jp _Start

; The Game Boy cartridge header data is patched over by rgbfix.
; This makes sure it doesn't get used for anything else.

	ds $0150 - @

ENDSECTION
