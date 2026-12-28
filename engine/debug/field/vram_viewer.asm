; Field debug VRAM VIEWER, adapted from Spaceworld's vram_viewer.asm.
; Shows the tiles in VRAM as a grid:
;   page 1: tiles $000-$0FF at $8000 (16x16)
;   page 2: tiles $100-$17F at $9000 (16x8, using the $8800 addressing mode)
; LEFT/RIGHT change page, START toggles the BG tile data area, A or B exits.

FieldDebug_VRAMViewer:
	call LoadFontTilePatterns
	call LoadTextBoxTilePatterns
	ld a, $ff
	ld [wUpdateSpritesEnabled], a
	call HideSprites
	xor a
	ld [wDebugVRAMPage], a
	call FieldDebug_VRAMDraw
.loop
	call DelayFrame
	call Joypad
	ldh a, [hJoyPressed]
	and a
	jr z, .loop
	bit B_PAD_A, a
	jr nz, .exit
	bit B_PAD_B, a
	jr nz, .exit
	bit B_PAD_START, a
	jr nz, .switch_blocks
	bit B_PAD_LEFT, a
	jr nz, .change_page
	bit B_PAD_RIGHT, a
	jr nz, .change_page
	jr .loop
.switch_blocks
	ldh a, [rLCDC]
	xor LCDC_BLOCKS
	ldh [rLCDC], a
	jr .loop
.change_page
	ld a, [wDebugVRAMPage]
	xor 1
	ld [wDebugVRAMPage], a
	call FieldDebug_VRAMDraw
	jr .loop
.exit
	ld a, LCDC_DEFAULT
	ldh [rLCDC], a
	call HideSprites
	ld a, 1
	ld [wUpdateSpritesEnabled], a
	ld a, FIELDDEBUG_RETURN_REOPEN
	ret

FieldDebug_VRAMDraw:
	hlcoord 0, 0
	ld bc, SCREEN_AREA
	ld a, ' '
	call FillMemory
	ld a, [wDebugVRAMPage]
	and a
	jr nz, .page1

	ld a, LCDC_DEFAULT | LCDC_BLOCK21
	ldh [rLCDC], a
	hlcoord 2, 1
	xor a
	ld c, 16
.row_loop
	push bc
	ld b, 16
.col_loop
	ld [hli], a
	inc a
	dec b
	jr nz, .col_loop
	ld de, 4
	add hl, de
	pop bc
	dec c
	jr nz, .row_loop
	jr .done

.page1
	ld a, LCDC_DEFAULT | LCDC_BLOCK01
	ldh [rLCDC], a
	hlcoord 2, 5
	xor a
	ld c, 8
.row_loop2
	push bc
	ld b, 16
.col_loop2
	ld [hli], a
	inc a
	dec b
	jr nz, .col_loop2
	ld de, 4
	add hl, de
	pop bc
	dec c
	jr nz, .row_loop2

.done
	ld a, 1
	ldh [hAutoBGTransferEnabled], a
	call Delay3
	ret
