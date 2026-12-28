; Field debug MINIGAMES submenu.
; Red has the slot machine. The two Gold minigames that Spaceworld lists
; here (Poker and Card Pair) are not in this engine yet.

FieldDebug_Minigames:
	ld a, [wDebugMinigameSel]
	cp 3
	jr c, .sel_ok
	xor a
	ld [wDebugMinigameSel], a
.sel_ok
	call LoadFontTilePatterns
	call LoadTextBoxTilePatterns
.draw
	call FieldDebug_ClearScreen
	hlcoord 0, 0
	ld b, 8
	ld c, 10
	call TextBoxBorder
	hlcoord 2, 1
	ld de, .Title
	call PlaceString
	hlcoord 2, 3
	ld de, .SlotsText
	call PlaceString
	hlcoord 2, 5
	ld de, .PokerText
	call PlaceString
	hlcoord 2, 7
	ld de, .PairText
	call PlaceString
	ld a, [wDebugMinigameSel]
	add a
	add 3
	ld b, a
	hlcoord 1, 0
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
	ld a, [wDebugMinigameSel]
	and a
	jr nz, .dec
	ld a, 3
.dec
	dec a
	ld [wDebugMinigameSel], a
	call FieldDebug_MoveSound
	jr .draw
.down
	ld a, [wDebugMinigameSel]
	inc a
	cp 3
	jr c, .store
	xor a
.store
	ld [wDebugMinigameSel], a
	call FieldDebug_MoveSound
	jp .draw
.cancel
	ld a, FIELDDEBUG_RETURN_REOPEN
	ret

.chosen
	ld a, [wDebugMinigameSel]
	and a
	jr z, .slots
	ld hl, .DevText
	call PrintText
	ld a, FIELDDEBUG_RETURN_REOPEN
	ret
.slots
	farcall PromptUserToPlaySlots
	ld a, FIELDDEBUG_RETURN_REOPEN
	ret

.Title:     db "MINIGAMES@"
.SlotsText: db "SLOTS@"
.PokerText: db "POKER@"
.PairText:  db "CARD PAIR@"
.DevText:
	text "Under development!"
	prompt
