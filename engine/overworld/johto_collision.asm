; Gen 2 per-block collision for the Johto overworld and interior tilesets.
; The Gen 2 tilesets store collision per 16x16 quadrant of each 32x32 block,
; which cannot be represented by the Gen 1 list of passable tile IDs.
;
; Input: d = map Y coordinate, e = map X coordinate (in 16x16 units).
; GetJohtoTileCollisionTypeAt:
;   Output: a = raw Gen 2 collision byte (also returned in d).
;           e is preserved.
; GetJohtoTileCollisionClassAt:
;   Output: a = collision class (0 = land, 1 = water, 2 = blocked), also in d.
;           carry set if the tile is not land-passable.
;           e is preserved.
GetJohtoTileCollisionTypeAt::
	push bc
	push de
	push hl
	ld a, [wCurMapTileset]
	cp JOHTO
	ld hl, JohtoCollisionTable
	jr z, .gotTable
	cp JOHTO_MODERN
	ld hl, JohtoModernCollisionTable
	jr z, .gotTable
	sub JOHTO_HOUSE
	sla a
	ld hl, JohtoInteriorCollisionTablePointers
	add l
	ld l, a
	jr nc, .noCarry0
	inc h
.noCarry0
	ld a, [hli]
	ld h, [hl]
	ld l, a
.gotTable
	push hl
; block Y = d / 2, stride = wCurMapWidth + 6
	ld a, [wCurMapWidth]
	add 6
	ld b, a
	ld a, d
	sra a
	add 3
	ld c, a
	ld hl, wOverworldMap
.rowLoop
	ld a, l
	add b
	ld l, a
	jr nc, .noCarry1
	inc h
.noCarry1
	dec c
	jr nz, .rowLoop
; add block X + 3
	ld a, e
	sra a
	add 3
	add l
	ld l, a
	jr nc, .noCarry2
	inc h
.noCarry2
	ld a, [hl]
; offset = block * 4 + quadrant (16-bit)
	ld b, 0
	sla a
	rl b
	sla a
	rl b
	ld c, a
	ld a, e
	and 1
	add c
	ld c, a
	jr nc, .noCarry3
	inc b
.noCarry3
	ld a, d
	and 1
	add a
	add c
	ld c, a
	jr nc, .noCarry4
	inc b
.noCarry4
	pop hl
	add hl, bc
	ld a, [hl]
	pop hl
	pop de
	pop bc
	ld d, a
	ret

GetJohtoTileCollisionClassAt::
	call GetJohtoTileCollisionTypeAt
	push de
	push hl
	ld hl, JohtoCollisionClassTable
	ld c, a
	ld b, 0
	add hl, bc
	ld a, [hl]
	pop hl
	pop de
	ld d, a
	and a
	ret z
	scf
	ret

INCLUDE "data/tilesets/johto_block_collision.asm"
