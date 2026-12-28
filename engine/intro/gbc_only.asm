; Pokémon Crystal-style GBC-only lockout screen.
; This code runs after the SGB border transfer, so it uses only DMG-compatible
; hardware registers and normal-speed timing.

GBCOnlyScreen::
	di

	; Wait for VBlank, then switch the LCD off cleanly if it is on.
	ldh a, [rLCDC]
	bit B_LCDC_ENABLE, a
	jr z, .lcdOff
.waitVBlank
	ldh a, [rLY]
	cp LY_VBLANK
	jr c, .waitVBlank
	xor a
	ldh [rLCDC], a

.lcdOff
	; Clear VRAM.
	ld hl, $8000
	ld bc, $2000
	xor a
.clearVram
	ld [hli], a
	dec bc
	ld a, b
	or c
	jr nz, .clearVram

	; Copy the uncompressed Crystal-style graphic (84 tiles) to $8000.
	ld hl, GBCOnlyGFX
	ld de, $8000
	ld bc, GBCOnlyGFXEnd - GBCOnlyGFX
.copyGfx
	ld a, [hli]
	ld [de], a
	inc de
	dec bc
	ld a, b
	or c
	jr nz, .copyGfx

	; Expand the 1bpp font to 2bpp at $8800 (BG tiles $80-$FF).
	ld hl, GBCOnlyFont
	ld de, $8800
	ld bc, GBCOnlyFontEnd - GBCOnlyFont
.copyFont
	ld a, [hli]
	ld [de], a
	inc de
	ld [de], a
	inc de
	dec bc
	ld a, b
	or c
	jr nz, .copyFont

	; Fill both BG maps with a blank tile ($7F).
	ld hl, vBGMap0
	ld bc, TILEMAP_AREA
	ld a, $7F
.fillMap
	ld [hli], a
	dec bc
	ld a, b
	or c
	jr nz, .fillMap

	call DrawGBCOnlyScreen

	; Set up the DMG-compatible LCD registers.
	xor a
	ldh [rSCX], a
	ldh [rSCY], a
	ld a, 7
	ldh [rWX], a
	xor a
	ldh [rWY], a
	ld a, %11100100
	ldh [rBGP], a
	ldh [rOBP0], a
	ldh [rOBP1], a
	ld a, LCDC_ON | LCDC_BG_ON | LCDC_BLOCK01
	ldh [rLCDC], a

	; Wait for the first VBlank, then wait for VBlank interrupts with halt.
.waitFrame
	ldh a, [rLY]
	cp LY_VBLANK
	jr c, .waitFrame
	ld a, IE_VBLANK
	ldh [rIE], a
.loop
	xor a
	ldh [rIF], a
	halt
	jr .loop


DrawGBCOnlyScreen:
	; Border tiles.
	ld hl, vBGMap0
	xor a
	ld [hl], a ; top-left
	inc hl
	ld a, 1 ; top
	ld b, SCREEN_WIDTH - 2
.top
	ld [hli], a
	dec b
	jr nz, .top
	ld a, 2 ; top-right
	ld [hl], a

	; Left and right columns.
	ld hl, vBGMap0 + SCREEN_WIDTH
	ld b, SCREEN_HEIGHT - 2
.sides
	ld a, 3 ; left
	ld [hl], a
	push hl
	ld a, l
	add SCREEN_WIDTH - 1
	ld l, a
	jr nc, .noCarry
	inc h
.noCarry
	ld a, 4 ; right
	ld [hl], a
	pop hl
	ld de, SCREEN_WIDTH
	add hl, de
	dec b
	jr nz, .sides

	; Bottom border.
	ld hl, vBGMap0 + (SCREEN_HEIGHT - 1) * SCREEN_WIDTH
	ld a, 5 ; bottom-left
	ld [hl], a
	inc hl
	ld a, 6 ; bottom
	ld b, SCREEN_WIDTH - 2
.bottom
	ld [hli], a
	dec b
	jr nz, .bottom
	ld a, 7 ; bottom-right
	ld [hl], a

	; Pokémon graphic: 14 x 4 tiles, starting at tile $08.
	ld hl, vBGMap0 + 2 * SCREEN_WIDTH + 3
	ld a, $08
	ld c, 4
.pokemonRow
	push bc
	ld b, 14
.pokemonCol
	ld [hli], a
	inc a
	dec b
	jr nz, .pokemonCol
	pop bc
	ld de, SCREEN_WIDTH - 14
	add hl, de
	dec c
	jr nz, .pokemonRow

	; Crystal graphic: 10 x 2 tiles, starting at tile $40.
	ld hl, vBGMap0 + 6 * SCREEN_WIDTH + 5
	ld a, $40
	ld c, 2
.crystalRow
	push bc
	ld b, 10
.crystalCol
	ld [hli], a
	inc a
	dec b
	jr nz, .crystalCol
	pop bc
	ld de, SCREEN_WIDTH - 10
	add hl, de
	dec c
	jr nz, .crystalRow

	; Message, centered on four lines.
	ld hl, GBCOnlyText1
	ld de, vBGMap0 + 10 * SCREEN_WIDTH + 2
	call DrawGBCOnlyString
	ld hl, GBCOnlyText2
	ld de, vBGMap0 + 11 * SCREEN_WIDTH + 1
	call DrawGBCOnlyString
	ld hl, GBCOnlyText3
	ld de, vBGMap0 + 12 * SCREEN_WIDTH + 4
	call DrawGBCOnlyString
	ld hl, GBCOnlyText4
	ld de, vBGMap0 + 13 * SCREEN_WIDTH + 2
	call DrawGBCOnlyString
	ret


DrawGBCOnlyString:
	ld a, [hli]
	and a
	ret z
	ld [de], a
	inc de
	jr DrawGBCOnlyString


GBCOnlyText1:
	db "This Game Pak is", 0
GBCOnlyText2:
	db "designed only for", 0
GBCOnlyText3:
	db "use with the", 0
GBCOnlyText4:
	db "Game Boy Color.", 0

GBCOnlyGFX:
	INCBIN "gfx/sgb/gbc_only.2bpp"
GBCOnlyGFXEnd:

GBCOnlyFont:
	INCBIN "gfx/font/font.1bpp"
GBCOnlyFontEnd:
