; Field debug TOOLGEAR submenu, adapted from Spaceworld's toolgear.asm.
; Red has no always-on toolgear overlay, so this menu keeps the clock and
; coordinate tools: show coords, show the RTC clock, and adjust the clock.

FieldDebug_Toolgear:
	ld a, [wDebugToolSel]
	cp 3
	jr c, .sel_ok
	xor a
	ld [wDebugToolSel], a
.sel_ok
	call LoadFontTilePatterns
	call LoadTextBoxTilePatterns
.draw
	call FieldDebug_ClearScreen
	hlcoord 4, 4
	ld b, 7
	ld c, 10
	call TextBoxBorder
	hlcoord 6, 6
	ld de, .CoordsText
	call PlaceString
	hlcoord 6, 8
	ld de, .ClockText
	call PlaceString
	hlcoord 6, 10
	ld de, .AdjustText
	call PlaceString
	ld a, [wDebugToolSel]
	add a
	add 6
	ld b, a
	hlcoord 5, 0
	ld de, SCREEN_WIDTH
.cursor_loop
	add hl, de
	dec b
	jr nz, .cursor_loop
	ld [hl], '▶'
	ld a, 1
	ldh [hAutoBGTransferEnabled], a
	call Delay3
.input
	call DelayFrame
	call Joypad
	ldh a, [hJoyPressed]
	and a
	jr z, .input
	bit B_PAD_B, a
	jp nz, .cancel
	bit B_PAD_START, a
	jp nz, .cancel
	bit B_PAD_UP, a
	jr nz, .up
	bit B_PAD_DOWN, a
	jr nz, .down
	bit B_PAD_A, a
	jr nz, .chosen
	jr .input
.up
	ld a, [wDebugToolSel]
	and a
	jr nz, .dec
	ld a, 3
.dec
	dec a
	ld [wDebugToolSel], a
	call FieldDebug_MoveSound
	jr .draw
.down
	ld a, [wDebugToolSel]
	inc a
	cp 3
	jr c, .store
	xor a
.store
	ld [wDebugToolSel], a
	call FieldDebug_MoveSound
	jp .draw
.cancel
	ld a, FIELDDEBUG_RETURN_REOPEN
	ret

.chosen
	ld a, [wDebugToolSel]
	and a
	jr z, .show_coords
	cp 1
	jr z, .show_clock
; adjust clock
	call FieldDebug_BackupMapScratch
	farcall SetClockPrompt
	call FieldDebug_RestoreMapScratch
	ld a, FIELDDEBUG_RETURN_REOPEN
	ret
.show_coords
	ld hl, .CoordsDisplayText
	call PrintText
	ld a, FIELDDEBUG_RETURN_REOPEN
	ret
.show_clock
	call FieldDebug_ReadRTC
	ld hl, .ClockDisplayText
	call PrintText
	ld a, FIELDDEBUG_RETURN_REOPEN
	ret

.CoordsText: db "COORDS@"
.ClockText:  db "CLOCK@"
.AdjustText: db "ADJUST@"

.CoordsDisplayText:
	text "MAP "
	text_decimal wCurMap, 1, 3
	next "X "
	text_decimal wXCoord, 1, 2
	text "  Y "
	text_decimal wYCoord, 1, 2
	prompt

.ClockDisplayText:
	text "DAY "
	text_decimal wDebugClockDay, 1, 1
	text "  "
	text_decimal wDebugClockHour, 1, 2
	text ":"
	text_decimal wDebugClockMin, 1, 2
	next "SEC "
	text_decimal wDebugClockSec, 1, 2
	prompt

; Reads the MBC3 RTC into wDebugClock* without touching the overlay bytes
; that the Trainer Gear code uses inside wOverworldMap.
FieldDebug_ReadRTC:
	ld a, RAMG_SRAM_ENABLE
	ld [$0000], a
	xor a
	ld [$6000], a
	ld a, 1
	ld [$6000], a
	xor a
	ld [$6000], a
	ld a, 1
	ld [$6000], a
	ld a, $08
	ld [$4000], a
	ld a, [$a000]
	and $3f
	ld [wDebugClockSec], a
	ld a, $09
	ld [$4000], a
	ld a, [$a000]
	and $3f
	ld [wDebugClockMin], a
	ld a, $0a
	ld [$4000], a
	ld a, [$a000]
	and $1f
	ld [wDebugClockHour], a
	ld a, $0b
	ld [$4000], a
	ld a, [$a000]
	and $07
	ld [wDebugClockDay], a
	xor a
	ld [$0000], a
	ret
