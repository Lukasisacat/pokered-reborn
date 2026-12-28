_Start::
	di
	ld sp, wStack
	ldh [hInitialA], a
	ld a, BANK(BootInit)
	ld [rROMB], a
	jp BootInit
