; Extra compatibility routines for the Johto game.

; Copy the two palette sets built by the Gold intro to the vblank buffers.
ApplyPals:
	ld a, 2
	ldh [rWBK], a
	ld hl, W2_BgPaletteData
	ld de, W2_BgPaletteDataBuffer
	ld b, 8 * PAL_SIZE
.copyBg
	ld a, [hli]
	ld [de], a
	inc de
	dec b
	jr nz, .copyBg
	ld hl, W2_SprPaletteData
	ld de, W2_SprPaletteDataBuffer
	ld b, 8 * PAL_SIZE
.copyOb
	ld a, [hli]
	ld [de], a
	inc de
	dec b
	jr nz, .copyOb
	ld a, 1
	ld [W2_BgPaletteDataModified], a
	ld [W2_SprPaletteDataModified], a
	xor a
	ldh [rWBK], a
	ret

RestoreMapAttributes::
	ret
