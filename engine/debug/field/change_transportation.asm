; Field debug CHANGE TRANSPORTATION submenu.
; Red supports walking, the Bicycle, and Surfing (Spaceworld's skateboard
; does not exist in this engine).

FieldDebug_ChangeTransportation:
	ld a, [wWalkBikeSurfState]
	cp 3
	jr c, .state_ok
	xor a
.state_ok
	ld [wDebugRideSel], a
	call LoadFontTilePatterns
	call LoadTextBoxTilePatterns
.draw
	call FieldDebug_ClearScreen
	hlcoord 4, 4
	ld b, 7
	ld c, 8
	call TextBoxBorder
	hlcoord 6, 6
	ld de, .WalkText
	call PlaceString
	hlcoord 6, 8
	ld de, .BikeText
	call PlaceString
	hlcoord 6, 10
	ld de, .SurfText
	call PlaceString
	ld a, [wDebugRideSel]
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
	ld a, [wDebugRideSel]
	and a
	jr nz, .dec
	ld a, 3
.dec
	dec a
	ld [wDebugRideSel], a
	call FieldDebug_MoveSound
	jr .draw
.down
	ld a, [wDebugRideSel]
	inc a
	cp 3
	jr c, .store
	xor a
.store
	ld [wDebugRideSel], a
	call FieldDebug_MoveSound
	jp .draw
.cancel
	ld a, FIELDDEBUG_RETURN_REOPEN
	ret

.chosen
	ld a, [wDebugRideSel]
	and a
	jr z, .walk
	cp 1
	jr z, .bike
; surf
	predef GetTileAndCoordsInFrontOfPlayer
	ld a, [wTileInFrontOfPlayer]
	cp $14
	jr z, .can_surf
	cp $32
	jr z, .can_surf
	cp $48
	jr z, .can_surf
	ld hl, .CannotSurfText
	call PrintText
	ld a, FIELDDEBUG_RETURN_REOPEN
	ret
.can_surf
	ld a, 2
	ld [wWalkBikeSurfState], a
	ld [wWalkBikeSurfStateCopy], a
	call LoadPlayerSpriteGraphics
	call PlayDefaultMusic
	ld hl, .NowSurfText
	call PrintText
	ld a, FIELDDEBUG_RETURN_REOPEN
	ret
.walk
	xor a
	ld [wWalkBikeSurfState], a
	ld [wWalkBikeSurfStateCopy], a
	call LoadPlayerSpriteGraphics
	call PlayDefaultMusic
	ld hl, .NowWalkText
	call PrintText
	ld a, FIELDDEBUG_RETURN_REOPEN
	ret
.bike
	ld a, 1
	ld [wWalkBikeSurfState], a
	ld [wWalkBikeSurfStateCopy], a
	call LoadPlayerSpriteGraphics
	call PlayDefaultMusic
	ld hl, .NowBikeText
	call PrintText
	ld a, FIELDDEBUG_RETURN_REOPEN
	ret

.WalkText: db "WALK@"
.BikeText: db "BIKE@"
.SurfText: db "SURF@"
.NowWalkText:
	text "Now walking!"
	prompt
.NowBikeText:
	text "On the BIKE!"
	prompt
.NowSurfText:
	text "Now SURFING!"
	prompt
.CannotSurfText:
	text "Can't surf here!"
	prompt
