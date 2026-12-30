DEF NOT_VISITED EQU $fe

DEF BIRD_BASE_TILE EQU $04

; Fly destinations: Kanto cities, then the Johto towns.
DEF NUM_FLY_DESTINATIONS EQU 17
DEF NUM_KANTO_FLY_DESTINATIONS EQU NUM_CITY_MAPS
DEF NUM_JOHTO_FLY_DESTINATIONS EQU NUM_FLY_DESTINATIONS - NUM_KANTO_FLY_DESTINATIONS

DisplayTownMap:
	call SetTownMapRegionFromCurrentMap
	call LoadTownMap
	ld hl, wUpdateSpritesEnabled
	ld a, [hl]
	push af
	ld [hl], $ff
	push hl
	ld a, $1
	ldh [hJoy7], a
	call DrawTownMapCurrentPlayerIcon
	ld hl, vSprites tile BIRD_BASE_TILE
	ld de, TownMapCursor
	lb bc, BANK(TownMapCursor), (TownMapCursorEnd - TownMapCursor) / TILE_1BPP_SIZE
	call CopyVideoDataDouble
	xor a
	ld [wWhichTownMapLocation], a
	jr .enterLoop

.townMapLoop
	hlcoord 0, 0
	lb bc, 1, 20
	call ClearScreenArea
	call GetActiveTownMapOrder
	ld a, [wWhichTownMapLocation]
	add a
	ld c, a
	ld b, 0
	add hl, bc
	ld e, [hl]
	inc hl
	ld d, [hl]
.enterLoop
	push de
	ld c, e
	ld b, d
	ld de, wTownMapCoords
	call LoadTownMapEntry16
	ld a, [wTownMapCoords]
	push hl
	call TownMapCoordsToOAMCoords
	ld a, $4
	ld [wOAMBaseTile], a
	ld hl, wShadowOAMSprite04
	call WriteTownMapSpriteOAM ; town map cursor sprite
	pop hl
	pop de
	ld de, wNameBuffer
.copyMapName
	ld a, [hli]
	ld [de], a
	inc de
	cp '@'
	jr nz, .copyMapName
	hlcoord 1, 0
	ld de, wNameBuffer
	call PlaceString
	ld hl, wShadowOAMSprite04
	ld de, wShadowOAMBackupSprite04
	ld bc, OBJ_SIZE * 4
	call CopyData
.inputLoop
	call TownMapSpriteBlinkingAnimation
	call JoypadLowSensitivity
	ldh a, [hJoy5]
	ld b, a
	and PAD_A | PAD_B | PAD_UP | PAD_DOWN | PAD_SELECT
	jr z, .inputLoop
	bit B_PAD_SELECT, b
	jr nz, .switchRegion
	ld a, SFX_TINK
	call PlaySound
	bit B_PAD_UP, b
	jr nz, .pressedUp
	bit B_PAD_DOWN, b
	jr nz, .pressedDown
	xor a
	ld [wTownMapSpriteBlinkingEnabled], a
	ldh [hJoy7], a
	ld [wAnimCounter], a
	call ExitTownMap
	pop hl
	pop af
	ld [hl], a
	ret
.switchRegion
	ld a, SFX_SWITCH
	call PlaySound
	ld a, [wDebugRegion]
	xor 1
	ld [wDebugRegion], a
	call DrawTownMapGraphic
	call DrawTownMapCurrentPlayerIcon
	xor a
	ld [wWhichTownMapLocation], a
	jp .townMapLoop
.pressedUp
	call GetTownMapOrderLength
	ld d, a
	ld a, [wWhichTownMapLocation]
	inc a
	cp d
	jr c, .noOverflow
	xor a
.noOverflow
	ld [wWhichTownMapLocation], a
	jp .townMapLoop
.pressedDown
	ld a, [wWhichTownMapLocation]
	dec a
	cp -1
	jr nz, .noUnderflow
	call GetTownMapOrderLength
	dec a
.noUnderflow
	ld [wWhichTownMapLocation], a
	jp .townMapLoop

; Set bit 0 of wDebugRegion to the region of the current map.
SetTownMapRegionFromCurrentMap:
	call IsJohtoMap
	ld b, a
	ld a, [wDebugRegion]
	and %11111110
	or b
	ld [wDebugRegion], a
	ret

; Draw the player icon on the Town Map. Hide it if the player is in the
; other region.
DrawTownMapCurrentPlayerIcon:
	call IsJohtoMap
	ld b, a
	ld a, [wDebugRegion]
	and 1
	cp b
	jr nz, .hide
	ld a, [wCurMap]
	ld e, a
	ld a, [wCurMap + 1]
	ld d, a
	ld b, 0
	jp DrawPlayerOrBirdSprite16
.hide
	ld hl, wShadowOAMSprite36YCoord
	ld b, 4
	ld de, OBJ_SIZE
.hideLoop
	ld [hl], SCREEN_HEIGHT_PX + OAM_Y_OFS
	add hl, de
	dec b
	jr nz, .hideLoop
	ld hl, wShadowOAMSprite36
	ld de, wShadowOAMBackupSprite36
	ld bc, OBJ_SIZE * 4
	jp CopyData

IsJohtoMap:
	ld a, [wCurMap + 1]
	and a
	jr nz, .isJohto
	ld a, [wCurMap]
	cp NEW_BARK_TOWN
	jr c, .checkTable
	cp GOLDENROD_CITY + 1
	jr c, .isJohto
.checkTable
	ld a, [wCurMap + 1]
	ld b, a
	ld a, [wCurMap]
	ld c, a
	ld de, wTownMapCoords
	call FindJohtoMapEntry
	jr c, .isJohto
	xor a
	ret
.isJohto
	ld a, 1
	and a
	ret

GetActiveTownMapOrder:
	ld a, [wDebugRegion]
	and 1
	jr nz, .johto
	ld hl, TownMapOrder
	ret
.johto
	ld hl, JohtoTownMapOrder
	ret

GetTownMapOrderLength:
	ld a, [wDebugRegion]
	and 1
	jr nz, .johtoLen
	ld a, (TownMapOrderEnd - TownMapOrder) / 2
	ret
.johtoLen
	ld a, (JohtoTownMapOrderEnd - JohtoTownMapOrder) / 2
	ret

INCLUDE "data/maps/town_map_order.asm"

TownMapCursor:
	INCBIN "gfx/town_map/town_map_cursor.1bpp"
TownMapCursorEnd:

LoadTownMap_Nest:
	call SetTownMapRegionFromCurrentMap
	call LoadTownMap
	ld hl, wUpdateSpritesEnabled
	ld a, [hl]
	push af
	ld [hl], $ff
	push hl
	call DisplayWildLocations
	call GetMonName
	hlcoord 1, 0
	call PlaceString
	ld h, b
	ld l, c
	ld de, MonsNestText
	call PlaceString
	call WaitForTextScrollButtonPress
	call ExitTownMap
	pop hl
	pop af
	ld [hl], a
	ret

MonsNestText:
	db "'s NEST@"

LoadTownMap_Fly::
	call ClearSprites
	call SetTownMapRegionFromCurrentMap
	call LoadTownMap
	call LoadPlayerSpriteGraphics
	call LoadFontTilePatterns
	ld de, BirdSprite
	ld hl, vSprites tile BIRD_BASE_TILE
	lb bc, BANK(BirdSprite), 12
	call CopyVideoData
	ld de, TownMapUpArrow
	ld hl, vChars1 tile $6d
	lb bc, BANK(TownMapUpArrow), (TownMapUpArrowEnd - TownMapUpArrow) / TILE_1BPP_SIZE
	call CopyVideoDataDouble
	call BuildFlyLocationsList
	ld hl, wUpdateSpritesEnabled
	ld a, [hl]
	push af
	ld [hl], $ff
	push hl
	hlcoord 0, 0
	ld de, ToText
	call PlaceString
	ld a, [wCurMap]
	ld e, a
	ld a, [wCurMap + 1]
	ld d, a
	ld b, $0
	call DrawPlayerOrBirdSprite16
	ld hl, wFlyLocationsList
	call FlyFindNextVisited
	decoord 18, 0
.townMapFlyLoop
	decoord 18, 0
	ld a, ' '
	ld [de], a
	push hl
	push hl
	hlcoord 3, 0
	lb bc, 1, 15
	call ClearScreenArea
	pop hl
	ld a, [hl]
	ld b, BIRD_BASE_TILE
	call DrawFlyDestinationSprite
	hlcoord 3, 0
	ld de, wNameBuffer
	call PlaceString
	ld c, 15
	call DelayFrames
	hlcoord 18, 0
	ld [hl], '▲'
	hlcoord 19, 0
	ld [hl], '▼'
	pop hl
.inputLoop
	push hl
	call DelayFrame
	call JoypadLowSensitivity
	ldh a, [hJoy5]
	ld b, a
	pop hl
	and PAD_A | PAD_B | PAD_UP | PAD_DOWN
	jr z, .inputLoop
	bit B_PAD_A, b
	jr nz, .pressedA
	ld a, SFX_TINK
	call PlaySound
	bit B_PAD_UP, b
	jr nz, .pressedUp
	bit B_PAD_DOWN, b
	jr nz, .pressedDown
	jr .pressedB
.pressedA
	ld a, SFX_HEAL_AILMENT
	call PlaySound
	ld a, [hl]
	call GetFlyDestinationMap ; de = 16-bit map ID
	ld a, e
	ld [wDestinationMap], a
	ld a, d
	ld [wDestinationMap + 1], a
	ld hl, wStatusFlags6
	set BIT_FLY_WARP, [hl]
	ASSERT wStatusFlags6 + 1 == wStatusFlags7
	inc hl
	set BIT_USED_FLY, [hl]
.pressedB
	xor a
	ld [wTownMapSpriteBlinkingEnabled], a
	call GBPalWhiteOutWithDelay3
	pop hl
	pop af
	ld [hl], a
	ret
.pressedUp
	decoord 18, 0
	inc hl
	ld a, [hl]
	cp $ff
	jr z, .wrapToStartOfList
	cp NOT_VISITED
	jr z, .pressedUp ; skip past unvisited towns
	jp .townMapFlyLoop
.wrapToStartOfList
	ld hl, wFlyLocationsList
	call FlyFindNextVisited
	jp .townMapFlyLoop
.pressedDown
	decoord 19, 0
	dec hl
	ld a, [hl]
	cp $ff
	jr z, .wrapToEndOfList
	cp NOT_VISITED
	jr z, .pressedDown ; skip past unvisited towns
	jp .townMapFlyLoop
.wrapToEndOfList
	ld hl, wFlyLocationsList + NUM_FLY_DESTINATIONS
	jr .pressedDown

ToText:
	db "To@"

; Point hl at the next visited Fly destination, wrapping if needed.
FlyFindNextVisited:
	ld b, NUM_FLY_DESTINATIONS
.loop
	ld a, [hl]
	cp $ff
	jr z, .wrap
	cp NOT_VISITED
	jr nz, .found
	inc hl
	dec b
	jr nz, .loop
.wrap
	ld hl, wFlyLocationsList
	ld b, NUM_FLY_DESTINATIONS
.loop2
	ld a, [hl]
	cp $ff
	jr z, .found
	cp NOT_VISITED
	jr nz, .found
	inc hl
	dec b
	jr nz, .loop2
.found
	ret

; Fly destination table. Indexes match wTownVisitedFlag bits for Kanto and
; wDebugRegion bits 1-6 for Johto.
FlyDestinationTable:
	dw PALLET_TOWN
	dw VIRIDIAN_CITY
	dw PEWTER_CITY
	dw CERULEAN_CITY
	dw LAVENDER_TOWN
	dw VERMILION_CITY
	dw CELADON_CITY
	dw FUCHSIA_CITY
	dw CINNABAR_ISLAND
	dw INDIGO_PLATEAU
	dw SAFFRON_CITY
	dw NEW_BARK_TOWN
	dw CHERRYGROVE_CITY
	dw VIOLET_CITY
	dw AZALEA_TOWN
	dw GOLDENROD_CITY
	dw ECRUTEAK_CITY

; Input: a = Fly destination index. Output: de = 16-bit map ID.
GetFlyDestinationMap:
	add a
	ld e, a
	ld d, 0
	ld hl, FlyDestinationTable
	add hl, de
	ld e, [hl]
	inc hl
	ld d, [hl]
	ret

; Input: a = Fly destination index. Switches the map background to that
; destination's region and redraws the player icon if needed.
SetFlyDestinationRegion:
	cp NUM_KANTO_FLY_DESTINATIONS
	ld b, 0
	jr c, .gotRegion
	ld b, 1
.gotRegion
	ld a, [wDebugRegion]
	and 1
	cp b
	ret z
	ld a, [wDebugRegion]
	xor 1
	ld [wDebugRegion], a
	call DrawTownMapGraphic
	call DrawTownMapCurrentPlayerIcon
	hlcoord 0, 0
	ld de, ToText
	jp PlaceString

; Input: a = Fly destination index, b = OAM base tile.
DrawFlyDestinationSprite:
	push bc
	push af
	call SetFlyDestinationRegion
	pop af
	call GetFlyDestinationMap
	pop bc
	jp DrawPlayerOrBirdSprite16

; Input: a = Fly destination index. Carry set if visited.
IsFlyDestinationVisited:
	cp NUM_KANTO_FLY_DESTINATIONS
	jr nc, .johto
	ld c, a
	ld hl, wTownVisitedFlag
	jr .test
.johto
	sub NUM_KANTO_FLY_DESTINATIONS
	inc a ; bits 1-6 of wDebugRegion
	ld c, a
	ld hl, wDebugRegion
.test
	ld a, c
	srl a
	srl a
	srl a
	ld e, a
	ld d, 0
	add hl, de
	ld a, c
	and 7
	ld b, a
	ld a, [hl]
	inc b
.shift
	dec b
	jr z, .check
	srl a
	jr .shift
.check
	and 1
	jr z, .notVisited
	scf
	ret
.notVisited
	and a
	ret

BuildFlyLocationsList:
	ld hl, wFlyAnimUsingCoordList
	ld [hl], $ff
	inc hl
	ld c, 0
.loop
	ld a, c
	cp NUM_FLY_DESTINATIONS
	jr nc, .done
	push bc
	push hl
	ld a, c
	call IsFlyDestinationVisited
	pop hl
	pop bc
	ld a, NOT_VISITED
	jr nc, .notVisited
	ld a, c
.notVisited
	ld [hli], a
	inc c
	jr .loop
.done
	ld [hl], $ff
; If no town is visited yet, make the first entry selectable instead of leaving
; the menu with no valid destination.
	ld hl, wFlyLocationsList
	ld b, NUM_FLY_DESTINATIONS
.checkAnyVisited
	ld a, [hli]
	cp NOT_VISITED
	jr nz, .hasVisited
	dec b
	jr nz, .checkAnyVisited
	ld hl, wFlyLocationsList
	ld [hl], 0
.hasVisited
	ret

; Called when entering a map. Sets the Johto Fly visited bit for Johto towns.
MarkJohtoFlyTownVisited::
	push bc
	push de
	push hl
	ld a, [wCurMap + 1]
	and a
	jr nz, .late
	ld a, [wCurMap]
	cp NEW_BARK_TOWN
	jr z, .newbark
	cp CHERRYGROVE_CITY
	jr z, .cherrygrove
	cp VIOLET_CITY
	jr z, .violet
	cp AZALEA_TOWN
	jr z, .azalea
	cp GOLDENROD_CITY
	jr z, .goldenrod
	jr .done
.late
	ld a, [wCurMap + 1]
	cp HIGH(ECRUTEAK_CITY)
	jr nz, .done
	ld a, [wCurMap]
	cp LOW(ECRUTEAK_CITY)
	jr nz, .done
	ld a, %01000000 ; bit 6 = Ecruteak City
	jr .set
.newbark
	ld a, %00000010 ; bit 1
	jr .set
.cherrygrove
	ld a, %00000100 ; bit 2
	jr .set
.violet
	ld a, %00001000 ; bit 3
	jr .set
.azalea
	ld a, %00010000 ; bit 4
	jr .set
.goldenrod
	ld a, %00100000 ; bit 5
.set
	ld hl, wDebugRegion
	or [hl]
	ld [hl], a
.done
	pop hl
	pop de
	pop bc
	ret

TownMapUpArrow:
	INCBIN "gfx/town_map/up_arrow.1bpp"
TownMapUpArrowEnd:

LoadTownMap:
	call GBPalWhiteOutWithDelay3
	call ClearScreen
	call UpdateSprites
	hlcoord 0, 0
	ld b, $12
	ld c, $12
	call TextBoxBorder
	call DisableLCD
	ld hl, WorldMapTileGraphics
	ld de, vChars2 tile $60
	ld bc, WorldMapTileGraphicsEnd - WorldMapTileGraphics
	ld a, BANK(WorldMapTileGraphics)
	call FarCopyData2
	ld hl, MonNestIcon
	ld de, vSprites tile $04
	ld bc, MonNestIconEnd - MonNestIcon
	ld a, BANK(MonNestIcon)
	call FarCopyDataDouble
	call DrawTownMapGraphic
	call EnableLCD
	ld b, SET_PAL_TOWN_MAP
	call RunPaletteCommand
	call Delay3
	call GBPalNormal
	xor a
	ld [wAnimCounter], a
	inc a
	ld [wTownMapSpriteBlinkingEnabled], a
	ret

; Draw the Kanto or Johto map tilemap for the active Town Map region.
DrawTownMapGraphic:
	hlcoord 0, 0
	ld a, [wDebugRegion]
	and 1
	ld de, CompressedMap
	jr z, .mapReady
	ld de, JohtoMapRLE
.mapReady
.nextTile
	ld a, [de]
	and a
	jr z, .done
	ld b, a
	and $f
	ld c, a
	ld a, b
	swap a
	and $f
	add $60
.writeRunLoop
	ld [hli], a
	dec c
	jr nz, .writeRunLoop
	inc de
	jr .nextTile
.done
	ret

CompressedMap:
	INCBIN "gfx/town_map/town_map.rle"
JohtoMapRLE:
	INCBIN "gfx/town_map/johto_map.rle"

ExitTownMap:
; clear town map graphics data and load usual graphics data
	xor a
	ld [wTownMapSpriteBlinkingEnabled], a
	call GBPalWhiteOut
	call ClearScreen
	call ClearSprites
	call LoadPlayerSpriteGraphics
	call LoadFontTilePatterns
	call UpdateSprites
	jp RunDefaultPaletteCommand

DrawPlayerOrBirdSprite:
; a = 8-bit map number
; b = OAM base tile
	ld e, a
	ld d, 0
	jp DrawPlayerOrBirdSprite16

DrawPlayerOrBirdSprite16:
; de = 16-bit map ID
; b = OAM base tile
	ld a, b
	ld [wOAMBaseTile], a
	ld c, e
	ld b, d
	ld de, wTownMapCoords
	call LoadTownMapEntry16
	ld a, [wTownMapCoords]
	push hl
	call TownMapCoordsToOAMCoords
	call WritePlayerOrBirdSpriteOAM
	pop hl
	ld de, wNameBuffer
.loop
	ld a, [hli]
	ld [de], a
	inc de
	cp '@'
	jr nz, .loop
	ld hl, wShadowOAM
	ld de, wShadowOAMBackup
	ld bc, OAM_COUNT * 4
	jp CopyData

DisplayWildLocations:
	farcall FindWildLocationsOfMon
	call ZeroOutDuplicatesInList
	ld hl, wShadowOAM
	ld de, wTownMapCoords
.loop
	ld a, [de]
	cp $ff
	jr z, .exitLoop
	and a
	jr z, .nextEntry
	push hl
	call LoadTownMapEntry
	pop hl
	ld a, [de]
	cp $19 ; Cerulean Cave's coordinates
	jr z, .nextEntry ; skip Cerulean Cave
	call TownMapCoordsToOAMCoords
	ld a, $4 ; nest icon tile no.
	ld [hli], a
	xor a
	ld [hli], a
.nextEntry
	inc de
	jr .loop
.exitLoop
	ld a, l
	and a ; were any OAM entries written?
	jr nz, .drawPlayerSprite
; if no OAM entries were written, print area unknown text
	hlcoord 1, 7
	ld b, 2
	ld c, 15
	call TextBoxBorder
	hlcoord 2, 9
	ld de, AreaUnknownText
	call PlaceString
	jr .done
.drawPlayerSprite
	ld a, [wCurMap]
	ld e, a
	ld a, [wCurMap + 1]
	ld d, a
	ld b, $0
	call DrawPlayerOrBirdSprite16
.done
	ld hl, wShadowOAM
	ld de, wShadowOAMBackup
	ld bc, OAM_COUNT * 4
	jp CopyData

AreaUnknownText:
	db " AREA UNKNOWN@"

TownMapCoordsToOAMCoords:
; in: lower nybble of a = x, upper nybble of a = y
; out: b and [hl] = (y * 8) + 24, c and [hl+1] = (x * 8) + 24
	push af
	and $f0
	srl a
	add 24
	ld b, a
	ld [hli], a
	pop af
	and $f
	swap a
	srl a
	add 24
	ld c, a
	ld [hli], a
	ret

WritePlayerOrBirdSpriteOAM:
	ld a, [wOAMBaseTile]
	and a
	ld hl, wShadowOAMSprite36 ; for player sprite
	jr z, WriteTownMapSpriteOAM
	ld hl, wShadowOAMSprite32 ; for bird sprite

WriteTownMapSpriteOAM:
	push hl

; Subtract 4 from c (X coord) and 4 from b (Y coord). However, the carry from c
; is added to b, so the net result is that only 3 is subtracted from b.
	lb hl, -4, -4
	add hl, bc

	ld b, h
	ld c, l
	pop hl

WriteSymmetricMonPartySpriteOAM_Far::
	call GetMonPartySpriteOAMArgs
	jp WriteSymmetricMonPartySpriteOAM

WriteAsymmetricMonPartySpriteOAM_Far::
	call GetMonPartySpriteOAMArgs
	jp WriteAsymmetricMonPartySpriteOAM

GetMonPartySpriteOAMArgs:
	ld c, $10
	ld h, HIGH(wShadowOAM)
	ldh a, [hPartyMonIndex]
	swap a
	ld l, a
	add $10
	ld b, a
	ret

WriteAsymmetricMonPartySpriteOAM:
; Writes 4 OAM blocks for a helix mon party sprite, since it does not have
; a vertical line of symmetry.
	lb de, 2, 2
.loop
	push de
	push bc
.innerLoop
	ld a, b
	ld [hli], a
	ld a, c
	ld [hli], a
	ld a, [wOAMBaseTile]
	ld [hli], a
	inc a
	ld [wOAMBaseTile], a
	xor a
	ld [hli], a
	inc d
	ld a, 8
	add c
	ld c, a
	dec e
	jr nz, .innerLoop
	pop bc
	pop de
	ld a, 8
	add b
	ld b, a
	dec d
	jr nz, .loop
	ret

WriteSymmetricMonPartySpriteOAM:
; Writes 4 OAM blocks for a mon party sprite other than a helix. All the
; sprites other than the helix one have a vertical line of symmetry which allows
; the X-flip OAM bit to be used so that only 2 rather than 4 tile patterns are
; needed.
	xor a
	ld [wSymmetricSpriteOAMAttributes], a
	lb de, 2, 2
.loop
	push de
	push bc
.innerLoop
	ld a, b
	ld [hli], a ; Y
	ld a, c
	ld [hli], a ; X
	ld a, [wOAMBaseTile]
	ld [hli], a ; tile
	ld a, [wSymmetricSpriteOAMAttributes]
	ld [hli], a ; attributes
	xor OAM_XFLIP
	ld [wSymmetricSpriteOAMAttributes], a
	inc d
	ld a, 8
	add c
	ld c, a
	dec e
	jr nz, .innerLoop
	pop bc
	pop de
	push hl
	ld hl, wOAMBaseTile
	inc [hl]
	inc [hl]
	pop hl
	ld a, 8
	add b
	ld b, a
	dec d
	jr nz, .loop
	ret

ZeroOutDuplicatesInList:
; replace duplicate bytes in the list of wild pokemon locations with 0
	ld de, wBuffer
.loop
	ld a, [de]
	inc de
	cp $ff
	ret z
	ld c, a
	ld l, e
	ld h, d
.zeroDuplicatesLoop
	ld a, [hl]
	cp $ff
	jr z, .loop
	cp c
	jr nz, .skipZeroing
	xor a
	ld [hl], a
.skipZeroing
	inc hl
	jr .zeroDuplicatesLoop

LoadTownMapEntry:
; in: a = map number
; out: lower nybble of [de] = x, upper nybble of [de] = y, hl = address of name
	cp FIRST_INDOOR_MAP
	jr c, .external
	ld bc, 4
	ld hl, InternalMapEntries
.loop
	cp [hl]
	jr c, .foundEntry
	add hl, bc
	jr .loop
.foundEntry
	inc hl
	jr .readEntry
.external
	ld hl, ExternalMapEntries
	ld c, a
	ld b, 0
	add hl, bc
	add hl, bc
	add hl, bc
.readEntry
	ld a, [hli]
	ld [de], a
	ld a, [hli]
	ld h, [hl]
	ld l, a
	ret

LoadTownMapEntry16:
; in: bc = 16-bit map ID, de = destination for packed coordinates
; out: [de] = packed coordinates, hl = name pointer
; Shared Johto interiors use wLastMap to place them in their parent town.
	ld a, b
	and a
	jr nz, .checkJohtoTable
	ld a, c
	cp JOHTO_POKECENTER_MAP
	jr z, .useLastMap
	cp JOHTO_MART_MAP
	jr z, .useLastMap
	cp JOHTO_SCHOOL
	jr z, .useLastMap
	cp JOHTO_HOUSE1
	jr z, .useLastMap
	cp JOHTO_HOUSE2
	jr z, .useLastMap
	cp JOHTO_HOUSE_7
	jr z, .useLastMap
	cp JOHTO_HOUSE_9
	jr z, .useLastMap
	cp JOHTO_HOUSE_10
	jr z, .useLastMap
	cp JOHTO_HOUSE_12
	jr z, .useLastMap
	cp GOLD_HOUSE
	jr z, .useLastMap
	jr .checkJohtoTable
.useLastMap
	ld a, [wLastMap + 1]
	ld b, a
	ld a, [wLastMap]
	ld c, a
	ld a, b
	or c
	jr z, .checkJohtoTableFallback
.checkJohtoTable
	call FindJohtoMapEntry
	ret c
	ld a, b
	and a
	jr nz, .unknown
	ld a, c
	jp LoadTownMapEntry
.checkJohtoTableFallback
	; wLastMap is zero in unusual cases; use the generic Johto entry.
	ld a, [wCurMap + 1]
	ld b, a
	ld a, [wCurMap]
	ld c, a
	call FindJohtoMapEntry
	ret c
.unknown
	ld a, (3 << 4) | 6 ; default to Ecruteak City
	ld [de], a
	ld hl, EcruteakCityName
	ret

; in: bc = map ID, de = destination for packed coordinates
; out: carry set if found, [de] = packed coordinates, hl = name pointer
FindJohtoMapEntry:
	ld hl, JohtoMapEntries
.loop
	ld a, [hli]
	cp $ff
	jr z, .notFound
	cp c
	jr nz, .skipLow
	ld a, [hli]
	cp b
	jr nz, .skipHigh
	ld a, [hli]
	ld [de], a
	ld a, [hli]
	ld h, [hl]
	ld l, a
	scf
	ret
.skipHigh
	inc hl
	inc hl
	inc hl
	jr .loop
.skipLow
	inc hl
	inc hl
	inc hl
	inc hl
	jr .loop
.notFound
	and a
	ret

INCLUDE "data/maps/town_map_entries.asm"

INCLUDE "data/maps/names.asm"

MonNestIcon:
	INCBIN "gfx/town_map/mon_nest_icon.1bpp"
MonNestIconEnd:

TownMapSpriteBlinkingAnimation::
	ld a, [wAnimCounter]
	inc a
	cp 25
	jr z, .hideSprites
	cp 50
	jr nz, .done
; show sprites when the counter reaches 50
	ld hl, wShadowOAMBackup
	ld de, wShadowOAM
	ld bc, (OAM_COUNT - 4) * 4
	call CopyData
	xor a
	jr .done
.hideSprites
	ld hl, wShadowOAMSprite00YCoord
	ld b, OAM_COUNT - 4
	ld de, OBJ_SIZE
.hideSpritesLoop
	ld [hl], SCREEN_HEIGHT_PX + OAM_Y_OFS
	add hl, de
	dec b
	jr nz, .hideSpritesLoop
	ld a, 25
.done
	ld [wAnimCounter], a
	jp DelayFrame
