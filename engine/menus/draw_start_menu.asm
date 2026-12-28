DrawStartMenu::
	CheckEvent EVENT_GOT_POKEDEX
	hlcoord 10, 0
	ld b, $10
	ld c, $08
	jr nz, .drawTextBoxBorder
	hlcoord 10, 0
	ld b, $0e
	ld c, $08
.drawTextBoxBorder
	call TextBoxBorder
	ld a, PAD_DOWN | PAD_UP | PAD_START | PAD_B | PAD_A
	ld [wMenuWatchedKeys], a
	ld a, $02
	ld [wTopMenuItemY], a
	ld a, $0b
	ld [wTopMenuItemX], a
	ld a, [wBattleAndStartSavedMenuItem]
	ld [wCurrentMenuItem], a
	ld [wLastMenuItem], a
	xor a
	ld [wMenuWatchMovingOutOfBounds], a
	ld hl, wStatusFlags5
	set BIT_NO_TEXT_DELAY, [hl]
	hlcoord 12, 2
	CheckEvent EVENT_GOT_POKEDEX
	ld a, $07
	jr z, .storeMenuItemCount
	ld de, StartMenuPokedexText
	call PrintStartMenuItem
	ld a, $08
.storeMenuItemCount
	ld [wMaxMenuItem], a
	ld de, StartMenuPokemonText
	call PrintStartMenuItem
	ld de, StartMenuItemText
	call PrintStartMenuItem
	ld de, wPlayerName
	call PrintStartMenuItem
	ld de, StartMenuPokegearText
	call PrintStartMenuItem
	ld a, [wStatusFlags4]
	bit BIT_LINK_CONNECTED, a
	ld de, StartMenuSaveText
	jr z, .printSaveOrResetText
	ld de, StartMenuResetText
.printSaveOrResetText
	call PrintStartMenuItem
	ld de, StartMenuOptionText
	call PrintStartMenuItem
	ld de, StartMenuExitText
	call PlaceString
	ld hl, wStatusFlags5
	res BIT_NO_TEXT_DELAY, [hl]
	ret

StartMenuPokedexText:
	db "POKéDEX@"
StartMenuPokemonText:
	db "POKéMON@"
StartMenuItemText:
	db "ITEM@"
StartMenuPokegearText:
	db "POKéGEAR@"
StartMenuSaveText:
	db "SAVE@"
StartMenuResetText:
	db "RESET@"
StartMenuExitText:
	db "EXIT@"
StartMenuOptionText:
	db "OPTION@"

PrintStartMenuItem:
	push hl
	call PlaceString
	pop hl
	ld de, SCREEN_WIDTH * 2
	add hl, de
	ret
