INCLUDE "color/data/map_palette_assignments.asm"
INCLUDE "color/data/gold_map_palettes.asm"

DEF TILESET_SIZE EQU $60

; Load colors for a new map and its tile placement, using the Johto/Gold map tables.
; Called with rWBK = 0. All stack pushes are made in WRAM bank 1 before switching
; to bank 2, and are popped only after returning to bank 1.
LoadTilesetPalette:
	push bc
	push de
	push hl

	xor a
	ldh [rWBK], a
	ld a, [wCurMapTileset]
	ld c, a
	ld a, [wCurMap]
	ld e, a
	ld a, [wCurMap + 1]
	ld d, a

	ld a, 2
	ldh [rWBK], a

	ld a, c
	ld [W2_LoadTileset], a
	ld a, 1
	ld [W2_TileBasedPalettes], a

	; Find the environment and map group for this 16-bit map ID.
	ld hl, GoldMapEnvironmentTable
	add hl, de
	ld a, [hl]
	and 7
	ld [W2_LoadEnv], a

	ld hl, GoldMapGroupTable
	add hl, de
	ld a, [hl]
	cp 27
	jr c, .groupOk
	ld a, 26
.groupOk
	ld [W2_LoadGroup], a

	; Load the eight background palettes for this environment (day colors).
	ld a, [W2_LoadEnv]
	and 7
	add a ; *2
	add a ; *4
	add a ; *8
	add a ; *16
	add a ; *32
	add 8 ; daytime offset
	ld e, a
	ld d, 0
	ld hl, GoldDayEnvironmentColors
	add hl, de
	ld de, W2_BgPaletteData
	ld b, 8
.envPalLoop
	push bc
	ld a, [hli]
	push hl
	ld l, a
	ld h, 0
	add hl, hl
	add hl, hl
	add hl, hl
	ld bc, GoldTilesetBGPalette
	add hl, bc
	ld c, 8
.copyColor
	ld a, [hli]
	ld [de], a
	inc de
	dec c
	jr nz, .copyColor
	pop hl
	pop bc
	dec b
	jr nz, .envPalLoop

	; Towns and routes use the map group's roof palette.
	ld a, [W2_LoadEnv]
	cp 1 ; TOWN
	jr z, .roof
	cp 2 ; ROUTE
	jr nz, .roofDone
.roof
	ld a, [W2_LoadGroup]
	cp 27
	jr c, .roofGroupOk
	ld a, 26
.roofGroupOk
	ld l, a
	ld h, 0
	add hl, hl
	add hl, hl
	add hl, hl
	ld bc, GoldRoofPals
	add hl, bc
	ld de, W2_BgPaletteData + 6 * 8
	ld c, 8
.roofLoop
	ld a, [hli]
	ld [de], a
	inc de
	dec c
	jr nz, .roofLoop
.roofDone

	; Load day overworld object palettes.
	ld hl, GoldMapObjectPals + 8 * PAL_SIZE
	ld de, W2_SprPaletteData
	ld c, 8 * PAL_SIZE
.obLoop
	ld a, [hli]
	ld [de], a
	inc de
	dec c
	jr nz, .obLoop

	; Copy the 96-byte palette map for the current tileset.
	ld a, [W2_LoadTileset]
	ld c, a
	ld hl, MapPaletteAssignments
	ld b, 0
	add hl, bc
	add hl, bc
	ld a, [hli]
	ld e, a
	ld a, [hl]
	ld d, a
	ld hl, W2_TilesetPaletteMap
	ld b, TILESET_SIZE
.copyLoop
	ld a, [de]
	inc de
	ld [hli], a
	dec b
	jr nz, .copyLoop

	ld b, $100 - TILESET_SIZE
	ld a, 7
.fillLoop
	ld [hli], a
	dec b
	jr nz, .fillLoop

	; Restore WRAM bank 1 before popping the saved registers.
	xor a
	ldh [rWBK], a
	pop hl
	pop de
	pop bc
	ret
