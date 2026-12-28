; Field debug WARP submenu, ported from Spaceworld's warp.asm.
; Uses the pokered FlyWarpData destinations plus the Gold-based Johto maps.

FieldDebug_Warp:
	ld a, [wDebugWarpIndex]
	cp FIELDDEBUG_WARP_COUNT
	jr c, .index_ok
	xor a
	ld [wDebugWarpIndex], a
.index_ok
	call LoadFontTilePatterns
	call LoadTextBoxTilePatterns
.draw
	call FieldDebug_DrawWarpMenu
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
	jr nz, .confirm
	jr .input
.up
	ld a, [wDebugWarpIndex]
	and a
	jr nz, .dec
	ld a, FIELDDEBUG_WARP_COUNT
.dec
	dec a
	ld [wDebugWarpIndex], a
	call FieldDebug_MoveSound
	jr .draw
.down
	ld a, [wDebugWarpIndex]
	inc a
	cp FIELDDEBUG_WARP_COUNT
	jr c, .store
	xor a
.store
	ld [wDebugWarpIndex], a
	call FieldDebug_MoveSound
	jr .draw
.cancel
	ld a, FIELDDEBUG_RETURN_REOPEN
	ret

.confirm
	call FieldDebug_GetWarpEntry
	ld a, [hli]
	ld [wDebugWarpMap], a
	ld a, [hli]
	ld [wDebugWarpTop], a
	ld a, [hli]
	ld [wDebugWarpX], a
	ld a, [hli]
	ld [wDebugWarpY], a
	ld a, [hl]
	ld [wDebugNumBuf], a
	jp FieldDebug_ExecuteWarp

FieldDebug_DrawWarpMenu:
	call FieldDebug_ClearScreen
	hlcoord 0, 0
	ld b, 11
	ld c, 12
	call TextBoxBorder
	hlcoord 2, 1
	ld de, .Title
	call PlaceString
	hlcoord 2, 11
	ld de, .Hint
	call PlaceString

	ld a, [wDebugWarpIndex]
	and %11111100
	ld [wDebugWarpTop], a
	ld c, 0
.row_loop
	ld a, c
	cp 4
	jr z, .rows_done
	ld a, [wDebugWarpTop]
	add c
	cp FIELDDEBUG_WARP_COUNT
	jr z, .rows_done
	jr nc, .rows_done
	call FieldDebug_WarpRowEntry
	push de
	hlcoord 2, 3
	ld a, c
	and a
	jr z, .coord_ok
.adv
	push bc
	ld bc, SCREEN_WIDTH * 2
	add hl, bc
	pop bc
	dec a
	jr nz, .adv
.coord_ok
	pop de
	push bc
	call PlaceString
	pop bc
	inc c
	jr .row_loop
.rows_done
	ld a, [wDebugWarpIndex]
	and %00000011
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
	ret

.Title: db "WARP@"
.Hint:  db "A:GO B:BACK@"

; Input: a = table index, c = row. Output: de = name pointer.
FieldDebug_WarpRowEntry:
	push bc
	ld hl, FieldDebug_WarpTable
	ld e, a
	ld d, 0
	add hl, de
	add hl, de
	add hl, de
	add hl, de
	add hl, de
	add hl, de
	add hl, de
	inc hl
	inc hl
	inc hl
	inc hl
	inc hl
	ld e, [hl]
	inc hl
	ld d, [hl]
	pop bc
	ret

FieldDebug_GetWarpEntry:
	ld a, [wDebugWarpIndex]
	ld e, a
	ld d, 0
	ld hl, FieldDebug_WarpTable
	add hl, de
	add hl, de
	add hl, de
	add hl, de
	add hl, de
	add hl, de
	add hl, de
	ret

FieldDebug_ExecuteWarp:
	ld sp, wStack
	ld a, [wCurMap]
	ld [wLastMap], a
	ld a, [wCurMap + 1]
	ld [wLastMap + 1], a
	ld a, [wDebugWarpMap]
	ld [wCurMap], a
	ld a, [wDebugWarpTop]
	ld [wCurMap + 1], a
	call FieldDebug_SetWarpViewPointer

	xor a
	ld [wWalkCounter], a
	ld [wJoyIgnore], a
	ld [wCableClubDestinationMap], a
	ld [wEnteringCableClub], a
	ld [wYOffsetSinceLastSpecialWarp], a
	ld [wXOffsetSinceLastSpecialWarp], a
	ldh [hJoyHeld], a
	ldh [hJoyPressed], a
	ldh [hTextID], a
	ld [wTextBoxID], a
	ld a, -1
	ld [wDestinationWarpID], a

	ld hl, wStatusFlags6
	res BIT_FLY_OR_DUNGEON_WARP, [hl]
	res BIT_FLY_WARP, [hl]
	res BIT_DUNGEON_WARP, [hl]
	res BIT_ESCAPE_WARP, [hl]
	res BIT_ALWAYS_ON_BIKE, [hl]
	ld hl, wCurMapTileset
	res BIT_NO_PREVIOUS_MAP, [hl]
	ld hl, wStatusFlags7
	res BIT_NO_MAP_MUSIC, [hl]
	ld hl, wFontLoaded
	res BIT_FONT_LOADED, [hl]

	ld a, 1
	ldh [hAutoBGTransferEnabled], a
	ldh [rIE], a
	ei
	farjp SpecialEnterMap

; Set the map view pointer and block coordinates like FlyWarpData does.
; Input: wDebugNumBuf = map width, wDebugWarpX/Y = tile coordinates.
FieldDebug_SetWarpViewPointer:
	ld a, [wDebugNumBuf]
	ld e, a
	ld d, 0
	ld hl, wOverworldMap + 7
	add hl, de
	ld a, e
	add 6
	ld e, a
	ld d, 0
	ld a, [wDebugWarpY]
	srl a
	ld c, a
.loop_y
	ld a, c
	and a
	jr z, .done_y
	add hl, de
	dec c
	jr .loop_y
.done_y
	ld a, [wDebugWarpX]
	srl a
	ld c, a
	ld b, 0
	add hl, bc
	ld a, l
	ld [wCurrentTileBlockMapViewPointer], a
	ld a, h
	ld [wCurrentTileBlockMapViewPointer + 1], a
	ld a, [wDebugWarpY]
	ld [wYCoord], a
	and 1
	ld [wYBlockCoord], a
	ld a, [wDebugWarpX]
	ld [wXCoord], a
	and 1
	ld [wXBlockCoord], a
	ret

; Each entry: 16-bit map id, x, y, map width, name pointer (7 bytes).
FieldDebug_WarpTable:
	dw NEW_BARK_TOWN
	db 6, 6
	db NEW_BARK_TOWN_WIDTH
	dw .new_bark
	dw CHERRYGROVE_CITY
	db 6, 6
	db CHERRYGROVE_CITY_WIDTH
	dw .cherrygrove
	dw ROUTE_29
	db 10, 8
	db ROUTE_29_WIDTH
	dw .route_29
	dw ROUTE_30
	db 6, 6
	db ROUTE_30_WIDTH
	dw .route_30
	dw ROUTE_27
	db 6, 6
	db ROUTE_27_WIDTH
	dw .route_27
	dw ROUTE_26
	db 6, 6
	db ROUTE_26_WIDTH
	dw .route_26
	dw PALLET_TOWN
	db 5, 6
	db PALLET_TOWN_WIDTH
	dw .pallet
	dw VIRIDIAN_CITY
	db 23, 26
	db VIRIDIAN_CITY_WIDTH
	dw .viridian
	dw PEWTER_CITY
	db 13, 26
	db PEWTER_CITY_WIDTH
	dw .pewter
	dw CERULEAN_CITY
	db 19, 18
	db CERULEAN_CITY_WIDTH
	dw .cerulean
	dw LAVENDER_TOWN
	db 3, 6
	db LAVENDER_TOWN_WIDTH
	dw .lavender
	dw VERMILION_CITY
	db 11, 4
	db VERMILION_CITY_WIDTH
	dw .vermilion
	dw CELADON_CITY
	db 41, 10
	db CELADON_CITY_WIDTH
	dw .celadon
	dw FUCHSIA_CITY
	db 19, 28
	db FUCHSIA_CITY_WIDTH
	dw .fuchsia
	dw CINNABAR_ISLAND
	db 11, 12
	db CINNABAR_ISLAND_WIDTH
	dw .cinnabar
	dw INDIGO_PLATEAU
	db 9, 6
	db INDIGO_PLATEAU_WIDTH
	dw .indigo
	dw SAFFRON_CITY
	db 9, 30
	db SAFFRON_CITY_WIDTH
	dw .saffron
	dw ROUTE_4
	db 11, 6
	db ROUTE_4_WIDTH
	dw .route_4
	dw ROUTE_10
	db 11, 20
	db ROUTE_10_WIDTH
	dw .route_10
	dw ROUTE_31
	db 10, 8
	db ROUTE_31_WIDTH
	dw .route_31
	dw VIOLET_CITY
	db 20, 20
	db VIOLET_CITY_WIDTH
	dw .violet
	dw ROUTE_36
	db 30, 8
	db ROUTE_36_WIDTH
	dw .route_36
	dw ROUTE_32
	db 10, 20
	db ROUTE_32_WIDTH
	dw .route_32
	dw ROUTE_33
	db 10, 8
	db ROUTE_33_WIDTH
	dw .route_33
	dw AZALEA_TOWN
	db 20, 12
	db AZALEA_TOWN_WIDTH
	dw .azalea
	dw ROUTE_34
	db 10, 10
	db ROUTE_34_WIDTH
	dw .route_34
	dw GOLDENROD_CITY
	db 20, 18
	db GOLDENROD_CITY_WIDTH
	dw .goldenrod
	dw SPROUT_TOWER_2F
	db 10, 12
	db SPROUT_TOWER_2F_WIDTH
	dw .sprout_2f
	dw SPROUT_TOWER_3F
	db 10, 12
	db SPROUT_TOWER_3F_WIDTH
	dw .sprout_3f
	dw SLOWPOKE_WELL_B1F
	db 10, 10
	db SLOWPOKE_WELL_B1F_WIDTH
	dw .slowpoke_well
	dw GOLDENROD_DEPT_STORE_2F
	db 6, 4
	db GOLDENROD_DEPT_STORE_2F_WIDTH
	dw .dept_2f
	dw GOLDENROD_DEPT_STORE_3F
	db 6, 4
	db GOLDENROD_DEPT_STORE_3F_WIDTH
	dw .dept_3f
	dw GOLDENROD_RADIO_TOWER_2F
	db 8, 4
	db GOLDENROD_RADIO_TOWER_2F_WIDTH
	dw .radio_2f
	dw VIOLET_POKECENTER
	db 3, 5
	db VIOLET_POKECENTER_WIDTH
	dw .violet_pc
	dw VIOLET_MART
	db 2, 5
	db VIOLET_MART_WIDTH
	dw .violet_mart
	dw ROUTE_37
	db 9, 8
	db ROUTE_37_WIDTH
	dw .route_37
	dw ECRUTEAK_CITY
	db 15, 24
	db ECRUTEAK_CITY_WIDTH
	dw .ecruteak
	dw ECRUTEAK_POKECENTER_1F
	db 3, 5
	db ECRUTEAK_POKECENTER_1F_WIDTH
	dw .ecruteak_pc
	dw ECRUTEAK_MART
	db 2, 5
	db ECRUTEAK_MART_WIDTH
	dw .ecruteak_mart
	dw DANCE_THEATER
	db 5, 10
	db DANCE_THEATER_WIDTH
	dw .dance
	dw TIN_TOWER_1F
	db 9, 11
	db TIN_TOWER_1F_WIDTH
	dw .tin_1f
	dw TIN_TOWER_2F
	db 9, 11
	db TIN_TOWER_2F_WIDTH
	dw .tin_2f
	dw BURNED_TOWER_1F
	db 9, 11
	db BURNED_TOWER_1F_WIDTH
	dw .burned_1f
	dw ROUTE_31_VIOLET_GATE
	db 4, 4
	db ROUTE_31_VIOLET_GATE_WIDTH
	dw .route_31_gate
	dw ROUTE_33_AZALEA_GATE
	db 4, 4
	db ROUTE_33_AZALEA_GATE_WIDTH
	dw .route_33_gate
DEF FIELDDEBUG_WARP_COUNT EQU 45

.new_bark:   db "NEW BARK@"
.cherrygrove: db "CHERRYGRV@"
.route_29:   db "ROUTE 29@"
.route_30:   db "ROUTE 30@"
.route_27:   db "ROUTE 27@"
.route_26:   db "ROUTE 26@"
.pallet:     db "PALLET@"
.viridian:   db "VIRIDIAN@"
.pewter:     db "PEWTER@"
.cerulean:   db "CERULEAN@"
.lavender:   db "LAVENDER@"
.vermilion:  db "VERMILION@"
.celadon:    db "CELADON@"
.fuchsia:    db "FUCHSIA@"
.cinnabar:   db "CINNABAR@"
.indigo:     db "INDIGO@"
.saffron:    db "SAFFRON@"
.route_4:    db "ROUTE 4@"
.route_10:   db "ROUTE 10@"
.route_31:   db "ROUTE 31@"
.violet:     db "VIOLET@"
.route_36:   db "ROUTE 36@"
.route_32:   db "ROUTE 32@"
.route_33:   db "ROUTE 33@"
.azalea:     db "AZALEA@"
.route_34:   db "ROUTE 34@"
.goldenrod:  db "GOLDEN@"
.sprout_2f: db "SPROUT 2F@"
.sprout_3f: db "SPROUT 3F@"
.slowpoke_well: db "SLOWWELL@"
.dept_2f: db "DEPT 2F@"
.dept_3f: db "DEPT 3F@"
.radio_2f: db "RADIO 2F@"
.violet_pc: db "VIOLET PC@"
.violet_mart: db "VIOLETMAR@"
.route_37: db "ROUTE 37@"
.ecruteak: db "ECRUTEAK@"
.ecruteak_pc: db "ECRUT PC@"
.ecruteak_mart: db "ECRUT MART@"
.dance: db "DANCE HALL@"
.tin_1f: db "TIN 1F@"
.tin_2f: db "TIN 2F@"
.burned_1f: db "BURNED 1F@"
.route_31_gate: db "R31 GATE@"
.route_33_gate: db "R33 GATE@"
