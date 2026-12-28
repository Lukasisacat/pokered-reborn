; Field debug SPRITE VIEWER, adapted from Spaceworld's sprite_viewer.asm.
; Lists the Red overworld sprite sheets (5 rows at a time), shows a selected
; sprite with its walking frames, and returns to the list with A or B.

DEF SPRITEVIEWER_NUM_ROWS EQU 5

FieldDebug_SpriteViewer:
	call LoadFontTilePatterns
	call LoadTextBoxTilePatterns
	ld a, $ff
	ld [wUpdateSpritesEnabled], a
	call HideSprites
	ld a, [wDebugSpriteSel]
	cp NUM_SPRITES
	jr c, .sel_ok
	xor a
	ld [wDebugSpriteSel], a
.sel_ok
.list_screen
	call FieldDebug_SpriteListDraw
.list_input
	call DelayFrame
	call Joypad
	ldh a, [hJoyPressed]
	and a
	jr z, .list_input
	bit B_PAD_B, a
	jr nz, .cancel
	bit B_PAD_START, a
	jr nz, .cancel
	bit B_PAD_UP, a
	jr nz, .up
	bit B_PAD_DOWN, a
	jr nz, .down
	bit B_PAD_A, a
	jr z, .list_input
	call FieldDebug_SpriteViewSelected
	jp .list_screen
.up
	ld a, [wDebugSpriteSel]
	and a
	jr nz, .dec
	ld a, NUM_SPRITES
.dec
	dec a
	ld [wDebugSpriteSel], a
	call FieldDebug_MoveSound
	jr .list_screen
.down
	ld a, [wDebugSpriteSel]
	inc a
	cp NUM_SPRITES
	jr c, .store
	xor a
.store
	ld [wDebugSpriteSel], a
	call FieldDebug_MoveSound
	jr .list_screen
.cancel
	call HideSprites
	ld a, 1
	ld [wUpdateSpritesEnabled], a
	ld a, FIELDDEBUG_RETURN_REOPEN
	ret

FieldDebug_SpriteListDraw:
	call FieldDebug_ClearScreen
	hlcoord 0, 0
	ld b, 16
	ld c, 14
	call TextBoxBorder
	hlcoord 2, 1
	ld de, .Title
	call PlaceString
	hlcoord 2, 16
	ld de, .Hint
	call PlaceString

; top = (wDebugSpriteSel / 5) * 5
	ld a, [wDebugSpriteSel]
	ld b, a
	ld c, 0
.top_loop
	ld a, b
	cp SPRITEVIEWER_NUM_ROWS
	jr c, .top_done
	sub SPRITEVIEWER_NUM_ROWS
	ld b, a
	ld a, c
	add SPRITEVIEWER_NUM_ROWS
	ld c, a
	jr .top_loop
.top_done
	ld a, c
	ld [wDebugScratch], a

	ld c, 0
.row_loop
	ld a, c
	cp SPRITEVIEWER_NUM_ROWS
	jr z, .rows_done
	ld a, [wDebugScratch]
	add c
	cp NUM_SPRITES
	jr z, .rows_done
	jr nc, .rows_done
	inc a
	ld [wDebugNumBuf], a
	push bc
	hlcoord 4, 3
	ld a, c
	and a
	jr z, .coord_ok
.row_adv
	ld de, SCREEN_WIDTH * 2
	add hl, de
	dec a
	jr nz, .row_adv
.coord_ok
	ld de, wDebugNumBuf
	lb bc, LEADING_ZEROES | 1, 3
	call PrintNumber
	pop bc
	inc c
	jr .row_loop
.rows_done
	ld a, [wDebugSpriteSel]
	ld b, a
	ld a, [wDebugScratch]
	ld c, a
	ld a, b
	sub c
	add a
	add 3
	ld b, a
	hlcoord 2, 0
	ld de, SCREEN_WIDTH
.cursor_loop
	add hl, de
	dec b
	jr nz, .cursor_loop
	ld [hl], '▶'
	ld a, 1
	ldh [hAutoBGTransferEnabled], a
	call Delay3
	ret

.Title: db "SPRITES@"
.Hint:  db "A:VIEW B:BACK@"

FieldDebug_SpriteViewSelected:
	call FieldDebug_ClearScreen
	call GBPalNormal
	hlcoord 4, 1
	ld de, .SpriteWord
	call PlaceString
	ld a, [wDebugSpriteSel]
	inc a
	ld [wDebugNumBuf], a
	hlcoord 11, 1
	ld de, wDebugNumBuf
	lb bc, LEADING_ZEROES | 1, 3
	call PrintNumber
	hlcoord 4, 16
	ld de, .Hint
	call PlaceString

	ld a, [wDebugSpriteSel]
	inc a
	call FieldDebug_LoadOverworldSheet
	call FieldDebug_SpriteSetOAM

	ld a, 1
	ldh [hAutoBGTransferEnabled], a
	call Delay3
	xor a
	ld [wDebugNumBuf], a
.anim_loop
	call DelayFrame
	call Joypad
	ldh a, [hJoyPressed]
	bit B_PAD_B, a
	jr nz, .done
	bit B_PAD_A, a
	jr nz, .done
	ld a, [wDebugSpriteTiles]
	cp 12
	jr nz, .anim_loop
	ld hl, wDebugNumBuf
	inc [hl]
	ld a, [hl]
	and 7
	jr nz, .anim_loop
	ld a, [wShadowOAMSprite00TileID]
	xor $80
	ld [wShadowOAMSprite00TileID], a
	inc a
	ld [wShadowOAMSprite01TileID], a
	inc a
	ld [wShadowOAMSprite02TileID], a
	inc a
	ld [wShadowOAMSprite03TileID], a
	jr .anim_loop
.done
	call HideSprites
	ret

.SpriteWord: db "SPRITE@"
.Hint:       db "B: BACK@"

; Input: a = picture ID (1..NUM_SPRITES).
FieldDebug_LoadOverworldSheet:
	dec a
	add a
	add a
	ld e, a
	ld d, 0
	ld hl, SpriteSheetPointerTable
	add hl, de
	ld a, [hli]
	ld e, a
	ld a, [hli]
	ld d, a
	ld a, e
	ld [wDebugPtr], a
	ld a, d
	ld [wDebugPtr + 1], a
	ld a, [hli]
	swap a
	and $0f
	ld [wDebugSpriteTiles], a
	ld a, [hli]
	ld [wDebugSpriteBank], a

	ld a, [wDebugSpriteTiles]
	ld c, a
	ld a, [wDebugSpriteBank]
	ld b, a
	ld a, [wDebugPtr]
	ld e, a
	ld a, [wDebugPtr + 1]
	ld d, a
	ld hl, vNPCSprites
	call CopyVideoData

	ld a, [wDebugSpriteTiles]
	cp 12
	ret nz
	ld a, [wDebugPtr]
	ld e, a
	ld a, [wDebugPtr + 1]
	ld d, a
	ld hl, 12 tiles
	add hl, de
	ld d, h
	ld e, l
	ld c, 12
	ld a, [wDebugSpriteBank]
	ld b, a
	ld hl, vNPCSprites2
	call CopyVideoData
	ret

FieldDebug_SpriteSetOAM:
	ld hl, wShadowOAMSprite00
	ld a, 88
	ld [hli], a
	ld a, 80
	ld [hli], a
	xor a
	ld [hli], a
	ld [hli], a
	ld a, 88
	ld [hli], a
	ld a, 88
	ld [hli], a
	ld a, 1
	ld [hli], a
	xor a
	ld [hli], a
	ld a, 96
	ld [hli], a
	ld a, 80
	ld [hli], a
	ld a, 2
	ld [hli], a
	xor a
	ld [hli], a
	ld a, 96
	ld [hli], a
	ld a, 88
	ld [hli], a
	ld a, 3
	ld [hli], a
	xor a
	ld [hli], a
	ret
