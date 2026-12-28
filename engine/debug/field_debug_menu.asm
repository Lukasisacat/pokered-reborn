; Spaceworld '97 Field Debug Menu port for pokered-crysaudio.
; Open it in the overworld with START+B.
; The menu layout (8x18 left box, 3 pages, 7 entries per page) and the page
; entries mirror pokegold-spaceworld's FieldDebugMenu.

SECTION "Spaceworld97FieldDebugMenu", ROMX

INCLUDE "data/debug/field_debug_entries.asm"

FieldDebugMenu::
	xor a
	ld [wJoyIgnore], a
	ld [wFieldDebugPage], a
	ld a, [wFieldDebugMenuCursorBuffer]
	cp 7
	jr c, .cursor_ok
	xor a
	ld [wFieldDebugMenuCursorBuffer], a
.cursor_ok
	call FieldDebug_LoadMenuFont
	call LoadTextBoxTilePatterns
	call FieldDebugMenu_Render

.loop
	call FieldDebugMenu_HandleInput
	ld b, a
	bit B_PAD_START, b
	jp nz, .close
	bit B_PAD_B, b
	jp nz, .close
	bit B_PAD_A, b
	jr z, .not_a

	call FieldDebugMenu_GetEntryId
	call FieldDebugMenu_ExecuteEntry
	cp FIELDDEBUG_RETURN_REOPEN
	jr z, .reopen
	cp FIELDDEBUG_RETURN_WAIT_INPUT
	jr z, .wait_input
	jr .close

.not_a
	bit B_PAD_LEFT, b
	jr nz, .prev_page
	ld a, [wFieldDebugPage]
	inc a
	cp FIELDDEBUG_NUM_PAGES
	jr c, .store_page
	xor a
	jr .store_page
.prev_page
	ld a, [wFieldDebugPage]
	and a
	jr nz, .dec_page
	ld a, FIELDDEBUG_NUM_PAGES
.dec_page
	dec a
.store_page
	ld [wFieldDebugPage], a
	ld a, SFX_PRESS_AB
	call PlaySound
	call FieldDebugMenu_Render
	jp .loop

.reopen
	call FieldDebug_ReloadOverworld
	call FieldDebug_LoadMenuFont
	call LoadTextBoxTilePatterns
	call FieldDebugMenu_Render
	jp .loop

.wait_input
	call FieldDebug_WaitForARelease
.close
	ld hl, wFontLoaded
	res BIT_FONT_LOADED, [hl]
	call FieldDebug_ReloadOverworld
	ret

FieldDebugMenu_HandleInput:
	ld a, 2
	ld [wTopMenuItemY], a
	ld a, 1
	ld [wTopMenuItemX], a
	ld a, [wFieldDebugMenuCursorBuffer]
	ld [wCurrentMenuItem], a
	ld [wLastMenuItem], a
	ld a, 6
	ld [wMaxMenuItem], a
	ld a, PAD_A | PAD_B | PAD_START | PAD_LEFT | PAD_RIGHT
	ld [wMenuWatchedKeys], a
	ld a, 1
	ld [wMenuWrappingEnabled], a
	xor a
	ld [wMenuWatchMovingOutOfBounds], a
	ld a, ' '
	ld [wTileBehindCursor], a
	ld hl, hUILayoutFlags
	res BIT_DOUBLE_SPACED_MENU, [hl]
	call HandleMenuInput
	push af
	ld a, [wCurrentMenuItem]
	ld [wFieldDebugMenuCursorBuffer], a
	pop af
	ret

FieldDebugMenu_GetEntryId:
	ld hl, FieldDebug_PagePointers
	ld a, [wFieldDebugPage]
	add a
	ld e, a
	ld d, 0
	add hl, de
	ld a, [hli]
	ld h, [hl]
	ld l, a
	inc hl
	ld a, [wFieldDebugMenuCursorBuffer]
	add l
	ld l, a
	jr nc, .ok
	inc h
.ok
	ld a, [hl]
	ret

FieldDebugMenu_ExecuteEntry:
	ld e, a
	ld d, 0
	ld hl, FieldDebug_Jumptable
	add hl, de
	add hl, de
	ld a, [hli]
	ld h, [hl]
	ld l, a
	jp hl

FieldDebugMenu_Render:
	hlcoord 0, 0
	ld b, 16
	ld c, 6
	call TextBoxBorder

	ld hl, FieldDebug_PagePointers
	ld a, [wFieldDebugPage]
	add a
	ld e, a
	ld d, 0
	add hl, de
	ld a, [hli]
	ld h, [hl]
	ld l, a
	inc hl
	ld b, 0
.entry_loop
	ld a, [hli]
	cp -1
	jr z, .entries_done
	push hl
	push bc
	call FieldDebug_PlaceMenuEntry
	pop bc
	pop hl
	inc b
	jr .entry_loop
.entries_done
	call FieldDebug_EnableBg0Transfer

	ld a, 2
	ld [wTopMenuItemY], a
	ld a, 1
	ld [wTopMenuItemX], a
	ld a, [wFieldDebugMenuCursorBuffer]
	ld [wCurrentMenuItem], a
	ld [wLastMenuItem], a
	ld a, ' '
	ld [wTileBehindCursor], a
	ld hl, hUILayoutFlags
	res BIT_DOUBLE_SPACED_MENU, [hl]
	call PlaceMenuCursor
	ret

; Input: a = entry id, b = row (0-6).
FieldDebug_PlaceMenuEntry:
	add a
	ld e, a
	ld d, 0
	ld hl, FieldDebug_MenuStringPtrs
	add hl, de
	ld a, [hli]
	ld d, [hl]
	ld e, a
	hlcoord 2, 2
	ld a, b
	and a
	jr z, .place
.loop
	push de
	ld de, SCREEN_WIDTH * 2
	add hl, de
	pop de
	dec a
	jr nz, .loop
.place
	call PlaceString
	ret

FieldDebug_GoToNextPage:
; Spaceworld quirk: NEXT only toggles between page 1 and page 2.
; LEFT/RIGHT still reach page 3.
	ld a, [wFieldDebugPage]
	and a
	jr z, .page_1
	xor a
	jr .load
.page_1
	ld a, 1
.load
	ld [wFieldDebugPage], a
	ld a, FIELDDEBUG_RETURN_REOPEN
	ret

FieldDebug_CloseMenu:
	ld a, FIELDDEBUG_RETURN_CLOSE
	ret

FieldDebug_Reset:
	jp SoftReset

FieldDebug_FrameType:
FieldDebug_ChangeTileset:
FieldDebug_NamePlayer:
FieldDebug_CableClub:
FieldDebug_NPCMovementTest:
FieldDebug_PokemonFollowing:
FieldDebug_FieldCut:
FieldDebug_MoveToRoute1Entrance:
FieldDebug_ToggleNPCMovement:
FieldDebug_ItemTest:
FieldDebug_FollowNPCTest:
FieldDebug_OpenMapViewer:
	ld hl, .UnderDevelopmentText
	call PrintText
	ld a, FIELDDEBUG_RETURN_REOPEN
	ret
.UnderDevelopmentText:
	text "Under development!"
	prompt

FieldDebug_CheckTile:
	predef GetTileAndCoordsInFrontOfPlayer
	ld hl, .CheckTileText
	call PrintText
	ld a, FIELDDEBUG_RETURN_REOPEN
	ret
.CheckTileText:
	text "Tile ahead: "
	text_decimal wTileInFrontOfPlayer, 1, 2
	next ""
	prompt

; Reload the overworld view and graphics after a submenu or on exit.
FieldDebug_LoadMenuFont:
	ld hl, wFontLoaded
	set BIT_FONT_LOADED, [hl]
	call LoadFontTilePatterns
	ret

FieldDebug_ReloadOverworld:
	; Restore the overworld window destination before reloading the map.
	ld a, HIGH(vBGMap1)
	ldh [hAutoBGTransferDest + 1], a
	xor a
	ldh [hAutoBGTransferDest], a
	ldh [hAutoBGTransferPortion], a
	ld a, 1
	ld [wUpdateSpritesEnabled], a
	call ReloadMapData
	call ReloadMapSpriteTilePatterns
	farcall RestoreMapAttributes
	call LoadGBPal
	ld a, 1
	ld [wUpdateSpritesEnabled], a
	ldh [hAutoBGTransferEnabled], a
	call Delay3
	ret

; Show the debug menu on BG 0 ($9800) and keep the auto BG transfer on.
FieldDebug_EnableBg0Transfer:
	; Clear any scroll left over from a step so the box starts at (0,0).
	xor a
	ldh [hSCX], a
	ldh [hSCY], a
	ld a, HIGH(vBGMap0)
	ldh [hAutoBGTransferDest + 1], a
	xor a
	ldh [hAutoBGTransferDest], a
	ldh [hAutoBGTransferPortion], a
	ld a, 1
	ldh [hAutoBGTransferEnabled], a
	call FieldDebug_AssignBg0TextAttrs
	call Delay3
	ret

; Give the 8x18 menu box clean text palette attributes on BG 0.
; Attribute palette 7 is white background with black text.
FieldDebug_AssignBg0TextAttrs:
	ldh a, [rVBK]
	push af
	ld a, 1
	ldh [rVBK], a
	ld hl, vBGMap0
	ld b, 18
.row
	ld c, 8
.col
	ld a, 7
	ld [hli], a
	dec c
	jr nz, .col
	ld de, TILEMAP_WIDTH - 8
	add hl, de
	dec b
	jr nz, .row
	pop af
	ldh [rVBK], a
	ret

FieldDebug_ClearScreen:
	hlcoord 0, 0
	ld bc, SCREEN_AREA
	ld a, ' '
	call FillMemory
	ld a, 1
	ldh [hAutoBGTransferEnabled], a
	call Delay3
	ret

FieldDebug_WaitForARelease:
	ld b, PAD_A
.loop
	call Joypad
	ldh a, [hJoyHeld]
	and b
	jr nz, .loop
	ret

FieldDebug_MoveSound:
	ld a, SFX_PRESS_AB
	call PlaySound
	ret

FieldDebug_BackupMapScratch:
	ld hl, wOverworldMap
	ld de, wDebugScratch
	ld bc, 7
	call CopyData
	ret

FieldDebug_RestoreMapScratch:
	ld hl, wDebugScratch
	ld de, wOverworldMap
	ld bc, 7
	call CopyData
	ret

INCLUDE "engine/debug/field/warp.asm"
INCLUDE "engine/debug/field/change_transportation.asm"
INCLUDE "engine/debug/field/toolgear.asm"
INCLUDE "engine/debug/field/pokemart.asm"
INCLUDE "engine/debug/field/minigames.asm"
INCLUDE "engine/debug/field/sprite_viewer.asm"
INCLUDE "engine/debug/field/vram_viewer.asm"
INCLUDE "engine/debug/field/misc.asm"
