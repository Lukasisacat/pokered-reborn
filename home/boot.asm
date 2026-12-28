; Boot sequence for the GBC-only build.
;
; Run SGB detection and the initial SGB border transfer first, while the CPU is
; still at normal speed. Then check whether the boot ROM left a GBC boot value
; in register A. Non-GBC systems go to the lockout screen. GBC systems switch
; to double speed before normal game initialization.

BootInit::
	di
	xor a
	ldh [rIF], a
	ldh [rIE], a

	; Bankswitch uses hLoadedROMBank to restore the caller's bank.
	ld a, BANK(BootInit)
	ldh [hLoadedROMBank], a
	ld [rROMB], a

	; SGB detection + initial border packets at 4 MHz.
	ld b, BANK(InitSGBBorder)
	ld hl, InitSGBBorder
	call Bankswitch
	di

	; Check the value the boot ROM left in A.
	ldh a, [hInitialA]
	cp BOOTUP_A_CGB ; $11 on standard GBC/AGB
	jr z, .gbc
	cp $12 ; $12 on custom SGBC / BGB GBC + initial SGB borders
	jr z, .gbc
	jr .notGbc

.gbc
	call SetDoubleSpeed
	ld a, TRUE
	ld [wOnCGB], a
	jp Init

.notGbc
	; DMG-compatible lockout path only. Do not touch rKEY1, rVBK, rSVBK,
	; or HDMA here.
	ld a, BANK(GBCOnlyScreen)
	ld [rROMB], a
	jp GBCOnlyScreen


; Switch the CPU to 8.38 MHz double speed mode. Only call this on GBC hardware.
SetDoubleSpeed::
	ld hl, rKEY1
	bit 7, [hl]
	jr nz, .done
	set 0, [hl]
	xor a
	ldh [rIF], a
	ldh [rIE], a
	ld a, $30
	ldh [rJOYP], a
	stop
	nop
.done
	ld hl, rKEY1
	bit 7, [hl]
	ret
