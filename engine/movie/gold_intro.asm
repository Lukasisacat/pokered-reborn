PlayGoldIntro::
	call GBPalWhiteOut
	xor a
	ldh [hAutoBGTransferEnabled], a
	ldh [hSCX], a
	ldh [hSCY], a
	ld a, SCREEN_HEIGHT_PX
	ldh [hWY], a
	call ClearSprites

	; Scene 1: Gold water and Lapras.
	call DisableLCD
	ld hl, GoldIntroWater1
	ld de, vChars2
	ld bc, 128 tiles
	ld a, BANK(GoldIntroWater1)
	call FarCopyData2
	ld hl, GoldIntroWaterTilemap
	ld de, vBGMap0
	ld bc, 512
	ld a, BANK(GoldIntroWaterTilemap)
	call FarCopyData2
	ld hl, GoldIntroWaterTilemap + 448
	ld de, vBGMap0 + 512
	ld bc, 64
	ld a, BANK(GoldIntroWaterTilemap)
	call FarCopyData2
	call GoldIntroClearAttrs
	ld hl, GoldIntroLaprasOAM
	ld de, vChars0
	ld bc, 56 tiles
	ld a, BANK(GoldIntroLaprasOAM)
	call FarCopyData2
	call ClearSprites
	ld hl, wShadowOAM
	xor a
	ld [wPlayerCharacterOAMTile], a
	ld d, 56 + OAM_Y_OFS
	ld b, 4
.laprasRow
	ld e, 52 + OAM_X_OFS
	ld c, 7
.laprasCol
	ld [hl], d
	inc hl
	ld [hl], e
	inc hl
	ld a, [wPlayerCharacterOAMTile]
	ld [hli], a
	add 2
	ld [wPlayerCharacterOAMTile], a
	xor a
	ld [hli], a
	ld a, e
	add 8
	ld e, a
	dec c
	jr nz, .laprasCol
	ld a, d
	add 16
	ld d, a
	dec b
	jr nz, .laprasRow
	ld hl, GoldIntroWaterBGPals
	ld de, GoldIntroWaterOBPals
	call GoldIntroApplyPalette
	ld hl, rLCDC
	set B_LCDC_OBJ_SIZE, [hl]
	call EnableLCD
	call DelayFrame
	ld a, MUSIC_GS_OPENING
	call PlayMusic
	ld c, 180
	call DelayFrames

	; Scene 2: Gold grass and Charizard.
	call DisableLCD
	ld hl, GoldIntroGrass1
	ld de, vChars2
	ld bc, 48 tiles
	ld a, BANK(GoldIntroGrass1)
	call FarCopyData2
	ld hl, GoldIntroGrassTilemap
	ld de, vBGMap0
	ld bc, 256
	ld a, BANK(GoldIntroGrassTilemap)
	call FarCopyData2
	ld hl, GoldIntroGrassTilemap
	ld de, vBGMap0 + 256
	ld bc, 256
	ld a, BANK(GoldIntroGrassTilemap)
	call FarCopyData2
	ld hl, GoldIntroGrassTilemap
	ld de, vBGMap0 + 512
	ld bc, 64
	ld a, BANK(GoldIntroGrassTilemap)
	call FarCopyData2
	call GoldIntroClearAttrs
	ld hl, GoldIntroCharizardOAM
	ld de, vChars0
	ld bc, 56 tiles
	ld a, BANK(GoldIntroCharizardOAM)
	call FarCopyData2
	call ClearSprites
	ld hl, wShadowOAM
	xor a
	ld [wPlayerCharacterOAMTile], a
	ld d, 40 + OAM_Y_OFS
	ld b, 4
.charizardRow
	ld e, 52 + OAM_X_OFS
	ld c, 7
.charizardCol
	ld [hl], d
	inc hl
	ld [hl], e
	inc hl
	ld a, [wPlayerCharacterOAMTile]
	ld [hli], a
	add 2
	ld [wPlayerCharacterOAMTile], a
	xor a
	ld [hli], a
	ld a, e
	add 8
	ld e, a
	dec c
	jr nz, .charizardCol
	ld a, d
	add 16
	ld d, a
	dec b
	jr nz, .charizardRow
	ld hl, GoldIntroGrassBGPals
	ld de, GoldIntroGrassOBPals
	call GoldIntroApplyPalette
	call EnableLCD
	call DelayFrame
	ld a, MUSIC_GS_OPENING_2
	call PlayMusic
	ld c, 180
	call DelayFrames
	call ClearSprites
	and a
	ret

GoldIntroClearAttrs:
	ld a, 1
	ldh [rVBK], a
	ld hl, vBGMap0
	ld bc, TILEMAP_AREA
	xor a
	call FillMemory
	xor a
	ldh [rVBK], a
	ret

GoldIntroApplyPalette:
	push de
	ldh a, [rIE]
	push af
	xor a
	ldh [rIE], a
	ld a, 2
	ldh [rSVBK], a
	ld de, wBGPals1
	ld bc, PAL_SIZE
	ld a, BANK(GoldIntroWaterBGPals)
	call FarCopyData2
	ld a, 1
	ldh [rSVBK], a
	pop af
	ldh [rIE], a
	pop hl
	ldh a, [rIE]
	push af
	xor a
	ldh [rIE], a
	ld a, 2
	ldh [rSVBK], a
	ld de, wOBPals1
	ld bc, PAL_SIZE
	ld a, BANK(GoldIntroWaterBGPals)
	call FarCopyData2
	ld a, 1
	ldh [rSVBK], a
	pop af
	ldh [rIE], a
	farcall ApplyPals
	ld a, 1
	ldh [hCGBPalUpdate], a
	ret
