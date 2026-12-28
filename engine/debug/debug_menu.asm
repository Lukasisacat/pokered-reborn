; Title screen debug menu, adapted from Spaceworld 97's debug menu.
DebugMenu:
IF DEF(_DEBUG)
	call ClearScreen

	; These debug names are used for TestBattle.
	; StartNewGameDebug uses the debug names from PrepareOakSpeech.
	ld hl, DebugBattlePlayerName
	ld de, wPlayerName
	ld bc, NAME_LENGTH
	call CopyData

	ld hl, DebugBattleRivalName
	ld de, wRivalName
	ld bc, NAME_LENGTH
	call CopyData

	call LoadFontTilePatterns
	call LoadTextBoxTilePatterns
	call ClearSprites
	call RunDefaultPaletteCommand

	hlcoord 5, 2
	ld b, 14
	ld c, 7
	call TextBoxBorder

	hlcoord 7, 4
	ld de, DebugMenuStrings
	call PlaceString

	ld a, TEXT_DELAY_MEDIUM
	ld [wOptions], a

	ld a, PAD_A | PAD_B | PAD_START
	ld [wMenuWatchedKeys], a
	xor a
	ld [wMenuJoypadPollCount], a
	ld [wCurrentMenuItem], a
	ld [wLastMenuItem], a
	ld [wMenuWatchMovingOutOfBounds], a
	ld a, 5
	ld [wMaxMenuItem], a
	ld a, 4
	ld [wTopMenuItemY], a
	ld a, 6
	ld [wTopMenuItemX], a
	ld a, ' '
	ld [wTileBehindCursor], a

	call HandleMenuInput
	bit B_PAD_B, a
	jp nz, DisplayTitleScreen
	bit B_PAD_START, a
	jp nz, DisplayTitleScreen

	ld a, [wCurrentMenuItem]
	ld e, a
	ld d, 0
	ld hl, DebugMenuJumpTable
	add hl, de
	add hl, de
	ld a, [hli]
	ld h, [hl]
	ld l, a
	jp hl

DebugMenuJumpTable:
	dw DebugMenuOptionFight
	dw DebugMenuOptionField
	dw DebugMenuOptionSound
	dw DebugMenuOptionGames
	dw DebugMenuOptionMon
	dw DebugMenuOptionName

DebugMenuStrings:
	db "FIGHT"
	next "FIELD"
	next "SOUND"
	next "GAMES"
	next "MON"
	next "NAME@"

DebugMenuOptionFight:
	jp TestBattle

DebugMenuOptionField:
	ld hl, wStatusFlags6
	set BIT_DEBUG_MODE, [hl]
	jp StartNewGameDebug

DebugMenuOptionSound:
DebugMenuOptionGames:
	ld hl, .UnderDevelopmentText
	call PrintText
	jp DebugMenu
.UnderDevelopmentText:
	text "Under development!"
	prompt

DebugMenuOptionMon:
	ld hl, wPokedexOwned
	ld de, wPokedexSeen
	ld b, (NUM_POKEMON + 7) / 8
	ld a, $ff
.loop
	ld [hli], a
	ld [de], a
	inc de
	dec b
	jr nz, .loop
	ld hl, .FilledText
	call PrintText
	jp DebugMenu
.FilledText:
	text "POKéDEX filled!"
	prompt

DebugMenuOptionName:
	call SaveScreenTilesToBuffer2
	farcall OpenTrainerGear
	ld a, MUSIC_TITLE_SCREEN
	call PlayMusic
	jp DebugMenu

DebugBattlePlayerName:
	db "Tom@"

DebugBattleRivalName:
	db "Juerry@"
ELSE
	ret
ENDC

TestBattle: ; unreferenced except in _DEBUG
.loop
	call GBPalNormal

	; Don't mess around with obedience.
	ld a, 1 << BIT_EARTHBADGE
	ld [wObtainedBadges], a

	ld hl, wStatusFlags7
	set BIT_TEST_BATTLE, [hl]

	; wNumBagItems and wBagItems are not initialized here,
	; and their garbage values happen to act as if EXP_ALL
	; is in the bag at the end of the test battle.
	; pokeyellow fixes this by initializing them with a
	; list of items.

	; Reset the party.
	ld hl, wPartyCount
	xor a
	ld [hli], a
	dec a
	ld [hl], a

	; Give the player a level 20 Rhydon.
	ld a, RHYDON
	ld [wCurPartySpecies], a
	ld a, 20
	ld [wCurEnemyLevel], a
	xor a
	ld [wMonDataLocation], a
	ld [wCurMap], a
	push af
	xor a
	ld [wCurMap + 1], a
	pop af
	call AddPartyMon

	; Fight against a level 20 Rhydon.
	ld a, RHYDON
	ld [wCurOpponent], a

	predef InitOpponent

	; When the battle ends, do it all again.
	; There are some graphical quirks in SGB mode.
	ld a, 1
	ld [wUpdateSpritesEnabled], a
	ldh [hAutoBGTransferEnabled], a
	jr .loop
