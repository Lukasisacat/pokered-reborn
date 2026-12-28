HandleLedges::
	ld a, [wMovementFlags]
	bit BIT_LEDGE_OR_FISHING, a
	ret nz
	ld a, [wCurMapTileset]
	cp JOHTO
	jr z, .johtoLedge
	cp JOHTO_MODERN
	jr z, .johtoLedge
	and a ; OVERWORLD
	ret nz
	predef GetTileAndCoordsInFrontOfPlayer
	ld a, [wSpritePlayerStateData1FacingDirection]
	ld b, a
	lda_coord 8, 9
	ld c, a
	ld a, [wTileInFrontOfPlayer]
	ld d, a
	ld hl, LedgeTiles
.loop
	ld a, [hli]
	cp $ff
	ret z
	cp b
	jr nz, .nextLedgeTile1
	ld a, [hli]
	cp c
	jr nz, .nextLedgeTile2
	ld a, [hli]
	cp d
	jr nz, .nextLedgeTile3
	ld a, [hl]
	ld e, a
	jr .foundMatch
.nextLedgeTile1
	inc hl
.nextLedgeTile2
	inc hl
.nextLedgeTile3
	inc hl
	jr .loop
.foundMatch
	ldh a, [hJoyHeld]
	and e
	ret z
	ld a, PAD_BUTTONS | PAD_CTRL_PAD
	ld [wJoyIgnore], a
	ld hl, wMovementFlags
	set BIT_LEDGE_OR_FISHING, [hl]
	call StartSimulatingJoypadStates
	ld a, e
	ld [wSimulatedJoypadStatesEnd], a
	ld [wSimulatedJoypadStatesEnd + 1], a
	ld a, $2
	ld [wSimulatedJoypadStatesIndex], a
	call LoadHoppingShadowOAM
	ld a, SFX_LEDGE
	call PlaySound
	ret

.johtoLedge
; A Gen 2 ledge tile is a normal land tile that supports a two-step hop
; when the player faces one of its allowed directions.
	ld a, [wYCoord]
	ld d, a
	ld a, [wXCoord]
	ld e, a
	farcall GetJohtoTileCollisionTypeAt
	ld a, d
	sub $a0 ; first Gen 2 hop collision type
	cp 8
	ret nc
	ld c, a
	ld b, 0
	ld hl, .hopFacingMasks
	add hl, bc
	ld e, [hl] ; allowed facing direction bits
	ld a, [wSpritePlayerStateData1FacingDirection]
	srl a
	srl a
	ld c, a
	ld b, 0
	ld hl, .facingBits
	add hl, bc
	ld a, [hl]
	and e
	ret z
	ld a, [wSpritePlayerStateData1FacingDirection]
	srl a
	srl a
	ld c, a
	ld b, 0
	ld hl, .ledgePads
	add hl, bc
	ld e, [hl]
	jr .foundMatch

.hopFacingMasks
; indexed by (collision - $a0), bits indexed by facing direction:
; bit 0 = down, bit 1 = up, bit 2 = left, bit 3 = right
	db %00001000 ; hop right
	db %00000100 ; hop left
	db %00000010 ; hop up
	db %00000001 ; hop down
	db %00001001 ; hop down/right
	db %00000101 ; hop down/left
	db %00001010 ; hop up/right
	db %00000110 ; hop up/left

.facingBits
	db 1, 2, 4, 8

.ledgePads
	db PAD_DOWN, PAD_UP, PAD_LEFT, PAD_RIGHT

INCLUDE "data/tilesets/ledge_tiles.asm"

LoadHoppingShadowOAM:
	ld hl, vChars1 tile $7f
	ld de, LedgeHoppingShadow
	lb bc, BANK(LedgeHoppingShadow), (LedgeHoppingShadowEnd - LedgeHoppingShadow) / TILE_1BPP_SIZE
	call CopyVideoDataDouble
	ld a, $9
	lb bc, $54, $48 ; b, c = y, x coordinates of shadow
	ld de, LedgeHoppingShadowOAMBlock
	call WriteOAMBlock
	ret

LedgeHoppingShadow:
	INCBIN "gfx/overworld/shadow.1bpp"
LedgeHoppingShadowEnd:

LedgeHoppingShadowOAMBlock:
; tile ID, attributes
	db $ff, OAM_PAL1
	db $ff, OAM_XFLIP
	db $ff, OAM_YFLIP
	db $ff, OAM_XFLIP | OAM_YFLIP
