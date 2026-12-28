DisplayStartMenu::
	ld a, BANK(StartMenu_Pokedex)
	ldh [hLoadedROMBank], a
	ld [rROMB], a
	ld a, SFX_START_MENU
	call PlaySound
RedisplayStartMenu::
	farcall DrawStartMenu
.loop
	call HandleMenuInput
	ld b, a
	bit B_PAD_UP, a
	jr z, .checkIfDownPressed
	ld a, [wCurrentMenuItem]
	and a
	jr nz, .loop
	ld a, 7
	jr nz, .wrapMenuItemId
	dec a
.wrapMenuItemId
	ld [wCurrentMenuItem], a
	call EraseMenuCursor
	jr .loop
.checkIfDownPressed
	bit B_PAD_DOWN, a
	jr z, .buttonPressed
	CheckEvent EVENT_GOT_POKEDEX
	ld a, [wCurrentMenuItem]
	ld c, 8
	jr nz, .checkIfPastBottom
	dec c
.checkIfPastBottom
	cp c
	jr nz, .loop
	xor a
	ld [wCurrentMenuItem], a
	call EraseMenuCursor
	jr .loop
.buttonPressed
	call PlaceUnfilledArrowMenuCursor
	ld a, [wCurrentMenuItem]
	ld [wBattleAndStartSavedMenuItem], a
	ld a, b
	and PAD_B | PAD_START
	jp nz, CloseStartMenu
	call SaveScreenTilesToBuffer2
	CheckEvent EVENT_GOT_POKEDEX
	ld a, [wCurrentMenuItem]
	jr nz, .displayMenuItem
	inc a
.displayMenuItem
	cp 0
	jp z, StartMenu_Pokedex
	cp 1
	jp z, StartMenu_Pokemon
	cp 2
	jp z, StartMenu_Item
	cp 3
	jp z, StartMenu_TrainerInfo
	cp 4
	call z, StartMenu_OpenPokegear
	cp 5
	jp z, StartMenu_SaveReset
	cp 6
	jp z, StartMenu_Option

