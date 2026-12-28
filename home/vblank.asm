VBlank::

	push af
	push bc
	push de
	push hl

	ldh a, [hLoadedROMBank]
	ld [wVBlankSavedROMBank], a

	ldh a, [hSCX]
	ldh [rSCX], a
	ldh a, [hSCY]
	ldh [rSCY], a

	ld a, [wDisableVBlankWYUpdate]
	and a
	jr nz, .ok
	ldh a, [hWY]
	ldh [rWY], a
.ok

	call AutoBgMapTransfer
	call VBlankCopyBgMap
	call RedrawRowOrColumn
	call VBlankCopy
	call VBlankCopyDouble
	call hDMARoutine

	; The palette upload must run before scanline $97, so keep it before
	; the slower sprite preparation below.
	farcall GbcVBlankHook

	ld a, BANK(PrepareOAMData)
	ldh [hLoadedROMBank], a
	ld [rROMB], a
	call PrepareOAMData
	farcall ColorNonOverworldSprites

	; VBlank-sensitive operations end.

	call Random

	ldh a, [hVBlankOccurred]
	and a
	jr z, .skipZeroing
	xor a
	ldh [hVBlankOccurred], a

.skipZeroing
	ldh a, [hFrameCounter]
	and a
	jr z, .skipDec
	dec a
	ldh [hFrameCounter], a

.skipDec
	call UpdateSound
;\tcall FadeOutAudio

;\tld a, [wAudioROMBank] ; music ROM bank
;\tldh [hLoadedROMBank], a
;\tld [rROMB], a

;\tcp BANK(Audio1_UpdateMusic)
;\tjr nz, .checkForAudio2
;.audio1
;\tcall Audio1_UpdateMusic
;\tjr .afterMusic
;.checkForAudio2
;\tcp BANK(Audio2_UpdateMusic)
;\tjr nz, .audio3
;.audio2
;\tcall Music_DoLowHealthAlarm
;\tcall Audio2_UpdateMusic
;\tjr .afterMusic
;.audio3
;\tcall Audio3_UpdateMusic
;.afterMusic

	farcall TrackPlayTime ; keep track of time played

	ldh a, [hDisableJoypadPolling]
	and a
	call z, ReadJoypad

	ld a, [wVBlankSavedROMBank]
	ldh [hLoadedROMBank], a
	ld [rROMB], a

	pop hl
	pop de
	pop bc
	pop af
	ret



DelayFrame::
; Wait for the next vblank interrupt.
; As a bonus, this saves battery.

DEF NOT_VBLANKED EQU 1

	ld a, NOT_VBLANKED
	ldh [hVBlankOccurred], a
.halt
	halt
	ldh a, [hVBlankOccurred]
	and a
	jr nz, .halt
	ret
