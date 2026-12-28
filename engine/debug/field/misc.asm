; Remaining field debug actions: heal, PC, Trainer Gear, Town Map, Teleport,
; Clear Event Flags (and the site of the combined under-development handlers).

FieldDebug_HealPokemon:
	farcall HealParty
	ld hl, .HealedText
	call PrintText
	ld a, FIELDDEBUG_RETURN_REOPEN
	ret
.HealedText:
	text "POKéMON healed!"
	prompt

FieldDebug_PCMenu:
	farcall ActivatePC
	ld a, FIELDDEBUG_RETURN_REOPEN
	ret

FieldDebug_TownMap:
	farcall DisplayTownMap
	ld a, FIELDDEBUG_RETURN_REOPEN
	ret

FieldDebug_TrainerGear:
	call SaveScreenTilesToBuffer2
	call FieldDebug_BackupMapScratch
	farcall OpenTrainerGear
	call FieldDebug_RestoreMapScratch
	ld a, FIELDDEBUG_RETURN_REOPEN
	ret

; Spaceworld's TELEPORT registers the current location as a teleport point.
; In Red the closest equivalent is wLastBlackoutMap, the map used by
; Teleport/blackout. It only works on maps with FlyWarpData coordinates.
FieldDebug_Teleport:
	ld a, [wCurMap]
	ld e, a
	ld a, [wCurMap + 1]
	ld d, a
	ld hl, FieldDebug_WarpTable
	ld b, FIELDDEBUG_WARP_COUNT
.search
	ld a, [hli]
	cp e
	jr nz, .next
	ld a, [hl]
	cp d
	jr z, .found
.next
	push bc
	ld bc, 6
	add hl, bc
	pop bc
	dec b
	jr nz, .search
	ld hl, .CannotText
	call PrintText
	ld a, FIELDDEBUG_RETURN_REOPEN
	ret
.found
	ld a, e
	ld [wLastBlackoutMap], a
	ld a, d
	ld [wLastBlackoutMap + 1], a
	ld hl, .RegisteredText
	call PrintText
	ld a, FIELDDEBUG_RETURN_REOPEN
	ret
.RegisteredText:
	text "TELEPORT POINT SET!"
	prompt
.CannotText:
	text "CAN'T SET IT HERE!"
	prompt

FieldDebug_ClearEventFlags:
	ld a, [wDebugEventSel]
	cp 2
	jr c, .sel_ok
	xor a
	ld [wDebugEventSel], a
.sel_ok
	call LoadFontTilePatterns
	call LoadTextBoxTilePatterns
.draw
	call FieldDebug_ClearScreen
	hlcoord 2, 5
	ld b, 4
	ld c, 12
	call TextBoxBorder
	hlcoord 4, 7
	ld de, .ClearText
	call PlaceString
	hlcoord 4, 9
	ld de, .FillText
	call PlaceString
	ld a, [wDebugEventSel]
	add a
	add 7
	ld b, a
	hlcoord 3, 0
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
	ld a, [wDebugEventSel]
	and a
	jr nz, .dec
	ld a, 2
.dec
	dec a
	ld [wDebugEventSel], a
	call FieldDebug_MoveSound
	jr .draw
.down
	ld a, [wDebugEventSel]
	inc a
	cp 2
	jr c, .store
	xor a
.store
	ld [wDebugEventSel], a
	call FieldDebug_MoveSound
	jr .draw
.cancel
	ld a, FIELDDEBUG_RETURN_REOPEN
	ret
.chosen
	ld a, [wDebugEventSel]
	and a
	jr nz, .fill
	ld hl, wEventFlags
	ld bc, (NUM_EVENTS + 7) / 8
	xor a
	call FillMemory
	ld hl, .ClearedText
	jr .show
.fill
	ld hl, wEventFlags
	ld bc, (NUM_EVENTS + 7) / 8
	ld a, $ff
	call FillMemory
	ld hl, .FilledText
.show
	call PrintText
	ld a, FIELDDEBUG_RETURN_REOPEN
	ret

.ClearText: db "CLEAR FLAGS@"
.FillText:  db "FILL FLAGS@"
.ClearedText:
	text "Event flags cleared!"
	prompt
.FilledText:
	text "Event flags filled!"
	prompt
