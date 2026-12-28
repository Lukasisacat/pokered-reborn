RestoreScreenTilesAndReloadTilePatterns::
	call ClearSprites
	ld a, $1
	ld [wUpdateSpritesEnabled], a
	call ReloadMapSpriteTilePatterns
	call LoadScreenTilesFromBuffer2
	call LoadTextBoxTilePatterns
	call RunDefaultPaletteCommand
	jr Delay3

GBPalWhiteOutWithDelay3::
	call GBPalWhiteOut

Delay3::
; The bg map is updated each frame in thirds.
; Wait three frames to let the bg map fully update.
	ld c, 3
	jp DelayFrames

GBPalNormal::
; Reset BGP and OBP0. CGB palette reset is handled in bank 1C.
	farjp PalNormal

GBPalWhiteOut::
; White out all palettes. CGB palette reset is handled in bank 1C.
	farjp PalWhiteOut

RunDefaultPaletteCommand::
	ld b, SET_PAL_DEFAULT
RunPaletteCommand::
	ld hl, wOnCGB
	ld a, [hli]
	or [hl]
	ret z
	predef_jump _RunPaletteCommand

; Gold-style CGB palette update queue.
; These routines live in Home so VBlank can call them directly.
UpdatePalsIfCGB::
	ldh a, [hCGB]
	and a
	ret z
UpdateCGBPals::
	ldh a, [hCGBPalUpdate]
	and a
	ret z
	ld a, 2
	ldh [rSVBK], a
	ld hl, wBGPals2
	ld a, $80
	ldh [rBGPI], a
	ld c, 8 * PAL_SIZE
.bgLoop
	ld a, [hli]
	ldh [rBGPD], a
	dec c
	jr nz, .bgLoop
	ld a, $80
	ldh [rOBPI], a
	ld c, 8 * PAL_SIZE
.objLoop
	ld a, [hli]
	ldh [rOBPD], a
	dec c
	jr nz, .objLoop
	xor a
	ldh [hCGBPalUpdate], a
	ld a, 1
	ldh [rSVBK], a
	scf
	ret

GetHealthBarColor::
; Return at hl the palette of
; an HP bar e pixels long.
	ld a, e
	cp 27
	ld d, 0 ; green
	jr nc, .gotColor
	cp 10
	inc d ; yellow
	jr nc, .gotColor
	inc d ; red
.gotColor
	ld [hl], d
	ret
