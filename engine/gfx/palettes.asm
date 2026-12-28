_RunPaletteCommand:
	call GetPredefRegisters
	ld a, b
	cp SET_PAL_DEFAULT
	jr nz, .not_default
	ld a, [wDefaultPaletteCommand]
.not_default
	cp SET_PAL_PARTY_MENU_HP_BARS
	jp z, UpdatePartyMenuBlkPacket
	ld l, a
	ld h, 0
	add hl, hl
	ld de, SetPalFunctions
	add hl, de
	ld a, [hli]
	ld h, [hl]
	ld l, a
	ld de, SendSGBPackets
	push de
	jp hl

SetPal_BattleBlack:
	ld hl, PalPacket_Black
	ld de, BlkPacket_Battle
	ret

; uses PalPacket_Empty to build a packet based on mon IDs and health color
SetPal_Battle:
	ld hl, PalPacket_Empty
	ld de, wPalPacket
	ld bc, $10
	call CopyData
	ld a, [wPlayerBattleStatus3]
	ld hl, wBattleMonSpecies
	call DeterminePaletteID
	ld b, a
	ld a, [wEnemyBattleStatus3]
	ld hl, wEnemyMonSpecies2
	call DeterminePaletteID
	ld c, a
	ld hl, wPalPacket + 1
	ld a, [wPlayerHPBarColor]
	add PAL_GREENBAR
	ld [hli], a
	inc hl
	ld a, [wEnemyHPBarColor]
	add PAL_GREENBAR
	ld [hli], a
	inc hl
	ld a, b
	ld [hli], a
	inc hl
	ld a, c
	ld [hl], a
	ld hl, wPalPacket
	ld de, BlkPacket_Battle
	ld a, SET_PAL_BATTLE
	ld [wDefaultPaletteCommand], a
	ret

SetPal_TownMap:
	ld hl, PalPacket_TownMap
	ld de, BlkPacket_WholeScreen
	ret

; uses PalPacket_Empty to build a packet based the mon ID
SetPal_StatusScreen:
	ld hl, PalPacket_Empty
	ld de, wPalPacket
	ld bc, $10
	call CopyData
	ld a, [wCurPartySpecies]
	cp NUM_POKEMON_INDEXES + 1
	jr c, .pokemon
	ld a, $1 ; not pokemon
.pokemon
	call DeterminePaletteIDOutOfBattle
	push af
	ld hl, wPalPacket + 1
	ld a, [wStatusScreenHPBarColor]
	add PAL_GREENBAR
	ld [hli], a
	inc hl
	pop af
	ld [hl], a
	ld hl, wPalPacket
	ld de, BlkPacket_StatusScreen
	ret

SetPal_PartyMenu:
	ld hl, PalPacket_PartyMenu
	ld de, wPartyMenuBlkPacket
	ret

SetPal_Pokedex:
	ld hl, PalPacket_Pokedex
	ld de, wPalPacket
	ld bc, $10
	call CopyData
	ld a, [wCurPartySpecies]
	call DeterminePaletteIDOutOfBattle
	ld hl, wPalPacket + 3
	ld [hl], a
	ld hl, wPalPacket
	ld de, BlkPacket_Pokedex
	ret

SetPal_Slots:
	ld hl, PalPacket_Slots
	ld de, BlkPacket_Slots
	ret

SetPal_TitleScreen:
	ld hl, PalPacket_Titlescreen
	ld de, BlkPacket_Titlescreen
	ret

; used mostly for menus and the Oak intro
SetPal_Generic:
	ld hl, PalPacket_Generic
	ld de, BlkPacket_WholeScreen
	ret

SetPal_NidorinoIntro:
	ld hl, PalPacket_NidorinoIntro
	ld de, BlkPacket_NidorinoIntro
	ret

SetPal_GameFreakIntro:
	ld hl, PalPacket_GameFreakIntro
	ld de, BlkPacket_GameFreakIntro
	ld a, SET_PAL_GENERIC
	ld [wDefaultPaletteCommand], a
	ret

; uses PalPacket_Empty to build a packet based on the current map
SetPal_Overworld:
	ld hl, PalPacket_Empty
	ld de, wPalPacket
	ld bc, $10
	call CopyData
	ld a, [wCurMapTileset]
	cp CEMETERY
	jr z, .PokemonTowerOrAgatha
	cp CAVERN
	jr z, .caveOrBruno
	ld a, [wCurMap + 1]
	and a
	jr nz, .normalDungeonOrBuilding
	ld a, [wCurMap]
	cp FIRST_INDOOR_MAP
	jr c, .townOrRoute
	cp CERULEAN_CAVE_2F
	jr c, .normalDungeonOrBuilding
	cp CERULEAN_CAVE_1F + 1
	jr c, .caveOrBruno
	cp LORELEIS_ROOM
	jr z, .Lorelei
	cp BRUNOS_ROOM
	jr z, .caveOrBruno
.normalDungeonOrBuilding
	ld a, [wCurMap + 1]
	cp HIGH(ROUTE_37)
	jr nz, .extraUseLastMap
	ld a, [wCurMap]
	cp LOW(ECRUTEAK_CITY)
	jr z, .extraEcruteakPalette
	cp LOW(ROUTE_37)
	jr z, .extraRoute37Palette
.extraUseLastMap
	ld a, [wLastMap] ; town or route that current dungeon or building is located
.townOrRoute
	cp NUM_CITY_MAPS
	jr c, .town
	ld a, PAL_ROUTE - 1
.town
	inc a ; a town's palette ID is its map ID + 1
	ld hl, wPalPacket + 1
	ld [hld], a
	ld de, BlkPacket_WholeScreen
	ld a, SET_PAL_OVERWORLD
	ld [wDefaultPaletteCommand], a
	ret
.extraRoute37Palette
	ld a, PAL_ROUTE
	jr .extraPalette
.extraEcruteakPalette
	ld a, PAL_PEWTER
.extraPalette
	ld hl, wPalPacket + 1
	ld [hld], a
	ld de, BlkPacket_WholeScreen
	ld a, SET_PAL_OVERWORLD
	ld [wDefaultPaletteCommand], a
	ret
.PokemonTowerOrAgatha
	ld a, PAL_GRAYMON - 1
	jr .town
.caveOrBruno
	ld a, PAL_CAVE - 1
	jr .town
.Lorelei
	xor a
	jr .town

; used when a Pokemon is the only thing on the screen
; such as evolution, trading and the Hall of Fame
SetPal_PokemonWholeScreen:
	push bc
	ld hl, PalPacket_Empty
	ld de, wPalPacket
	ld bc, $10
	call CopyData
	pop bc
	ld a, c
	and a
	ld a, PAL_BLACK
	jr nz, .next
	ld a, [wWholeScreenPaletteMonSpecies]
	call DeterminePaletteIDOutOfBattle
.next
	ld [wPalPacket + 1], a
	ld hl, wPalPacket
	ld de, BlkPacket_WholeScreen
	ret

SetPal_TrainerCard:
	ld hl, BlkPacket_TrainerCard
	ld de, wTrainerCardBlkPacket
	ld bc, $40
	call CopyData
	ld de, BadgeBlkDataLengths
	ld hl, wTrainerCardBlkPacket + 2
	ld a, [wObtainedBadges]
	ld c, NUM_BADGES
.badgeLoop
	srl a
	push af
	jr c, .haveBadge
; The player doesn't have the badge, so zero the badge's blk data.
	push bc
	ld a, [de]
	ld c, a
	xor a
.zeroBadgeDataLoop
	ld [hli], a
	dec c
	jr nz, .zeroBadgeDataLoop
	pop bc
	jr .nextBadge
.haveBadge
; The player does have the badge, so skip past the badge's blk data.
	ld a, [de]
.skipBadgeDataLoop
	inc hl
	dec a
	jr nz, .skipBadgeDataLoop
.nextBadge
	pop af
	inc de
	dec c
	jr nz, .badgeLoop
	ld hl, PalPacket_TrainerCard
	ld de, wTrainerCardBlkPacket
	ret

SetPalFunctions:
; entries correspond to SET_PAL_* constants
	dw SetPal_BattleBlack
	dw SetPal_Battle
	dw SetPal_TownMap
	dw SetPal_StatusScreen
	dw SetPal_Pokedex
	dw SetPal_Slots
	dw SetPal_TitleScreen
	dw SetPal_NidorinoIntro
	dw SetPal_Generic
	dw SetPal_Overworld
	dw SetPal_PartyMenu
	dw SetPal_PokemonWholeScreen
	dw SetPal_GameFreakIntro
	dw SetPal_TrainerCard

; The length of the blk data of each badge on the Trainer Card.
; The Rainbow Badge has 3 entries because of its many colors.
BadgeBlkDataLengths:
	db 6     ; Boulder Badge
	db 6     ; Cascade Badge
	db 6     ; Thunder Badge
	db 6 * 3 ; Rainbow Badge
	db 6     ; Soul Badge
	db 6     ; Marsh Badge
	db 6     ; Volcano Badge
	db 6     ; Earth Badge

DeterminePaletteID:
	bit TRANSFORMED, a ; a is battle status 3
	ld a, PAL_GRAYMON  ; if the mon has used Transform, use Ditto's palette
	ret nz
	ld a, [hl]
DeterminePaletteIDOutOfBattle:
	ld [wPokedexNum], a
	and a ; is the mon index 0?
	jr z, .skipDexNumConversion
	push bc
	predef IndexToPokedex
	pop bc
	ld a, [wPokedexNum]
.skipDexNumConversion
	ld e, a
	ld d, 0
	ld hl, MonsterPalettes ; not just for Pokemon, Trainers use it too
	add hl, de
	ld a, [hl]
	ret

InitPartyMenuBlkPacket:
	ld hl, BlkPacket_PartyMenu
	ld de, wPartyMenuBlkPacket
	ld bc, $30
	jp CopyData

UpdatePartyMenuBlkPacket:
; Update the blk packet with the palette of the HP bar that is
; specified in [wWhichPartyMenuHPBar].
	ld hl, wPartyMenuHPBarColors
	ld a, [wWhichPartyMenuHPBar]
	ld e, a
	ld d, 0
	add hl, de
	ld e, l
	ld d, h
	ld a, [de]
	and a
	ld e, (1 << 2) | 1 ; green
	jr z, .next
	dec a
	ld e, (2 << 2) | 2 ; yellow
	jr z, .next
	ld e, (3 << 2) | 3 ; red
.next
	push de
	ld hl, wPartyMenuBlkPacket + 8 + 1
	ld bc, 6
	ld a, [wWhichPartyMenuHPBar]
	call AddNTimes
	pop de
	ld [hl], e
	ld a, [wOnCGB]
	and a
	ret z
	ld hl, PalPacket_PartyMenu
	ld de, wPartyMenuBlkPacket
	jp ApplyCGBPalettes

SendSGBPacket:
;check number of packets
	ld a, [hl]
	and $07
	ret z
; store number of packets in B
	ld b, a
.loop2
; save B for later use
	push bc
; disable ReadJoypad to prevent it from interfering with sending the packet
	ld a, 1
	ldh [hDisableJoypadPolling], a
; send RESET signal (P14=LOW, P15=LOW)
	xor a ; JOYP_SGB_START
	ldh [rJOYP], a
; set P14=HIGH, P15=HIGH
	ld a, JOYP_SGB_FINISH
	ldh [rJOYP], a
;load length of packets (16 bytes)
	ld b, 16
.nextByte
;set bit counter (8 bits per byte)
	ld e, 8
; get next byte in the packet
	ld a, [hli]
	ld d, a
.nextBit0
	bit 0, d
; if 0th bit is not zero set P14=HIGH, P15=LOW (send bit 1)
	ld a, JOYP_SGB_ONE
	jr nz, .next0
; else (if 0th bit is zero) set P14=LOW, P15=HIGH (send bit 0)
	ld a, JOYP_SGB_ZERO
.next0
	ldh [rJOYP], a
; must set P14=HIGH,P15=HIGH between each "pulse"
	ld a, JOYP_SGB_FINISH
	ldh [rJOYP], a
; rotation will put next bit in 0th position (so  we can always use command
; "bit 0, d" to fetch the bit that has to be sent)
	rr d
; decrease bit counter so we know when we have sent all 8 bits of current byte
	dec e
	jr nz, .nextBit0
	dec b
	jr nz, .nextByte
; send bit 0 as a "stop bit" (end of parameter data)
	ld a, JOYP_SGB_ZERO
	ldh [rJOYP], a
; set P14=HIGH,P15=HIGH
	ld a, JOYP_SGB_FINISH
	ldh [rJOYP], a
	xor a
	ldh [hDisableJoypadPolling], a
; wait for about 70000 cycles
	call Wait7000
; restore (previously pushed) number of packets
	pop bc
	dec b
; return if there are no more packets
	ret z
; else send 16 more bytes
	jr .loop2

LoadSGB:
	xor a
	ld [wOnSGB], a
	call CheckSGB
	ret nc
	ld a, 1
	ld [wOnSGB], a
	ld a, [wOnCGB]
	and a
	jr z, .notCGB
	ret
.notCGB
	di
	call PrepareSuperNintendoVRAMTransfer
	ei
	ld a, 1
	ld [wCopyingSGBTileData], a
	ld de, ChrTrnPacket
	ld hl, SGBBorderGraphics
	call CopyGfxToSuperNintendoVRAM
	xor a
	ld [wCopyingSGBTileData], a
	ld de, PctTrnPacket
	ld hl, BorderPalettes
	call CopyGfxToSuperNintendoVRAM
	xor a
	ld [wCopyingSGBTileData], a
	ld de, PalTrnPacket
	ld hl, SuperPalettes
	call CopyGfxToSuperNintendoVRAM
	call ClearVram
	ld hl, MaskEnCancelPacket
	jp SendSGBPacket

PrepareSuperNintendoVRAMTransfer:
	ld hl, .packetPointers
	ld c, 9
.loop
	push bc
	ld a, [hli]
	push hl
	ld h, [hl]
	ld l, a
	call SendSGBPacket
	pop hl
	inc hl
	pop bc
	dec c
	jr nz, .loop
	ret

.packetPointers
; Only the first packet is needed.
	dw MaskEnFreezePacket
	dw DataSndPacket1
	dw DataSndPacket2
	dw DataSndPacket3
	dw DataSndPacket4
	dw DataSndPacket5
	dw DataSndPacket6
	dw DataSndPacket7
	dw DataSndPacket8

CheckSGB:
; Returns whether the game is running on an SGB in carry.
	ld hl, MltReq2Packet
	di
	call SendSGBPacket
	ld a, 1
	ldh [hDisableJoypadPolling], a
	ei
	call Wait7000
	ldh a, [rJOYP]
	and JOYP_SGB_MLT_REQ
	cp JOYP_SGB_MLT_REQ
	jr nz, .isSGB
	ld a, JOYP_SGB_ZERO
	ldh [rJOYP], a
	ldh a, [rJOYP]
	ldh a, [rJOYP]
	call Wait7000
	call Wait7000
	ld a, JOYP_SGB_FINISH
	ldh [rJOYP], a
	call Wait7000
	call Wait7000
	ld a, JOYP_SGB_ONE
	ldh [rJOYP], a
	ldh a, [rJOYP]
	ldh a, [rJOYP]
	ldh a, [rJOYP]
	ldh a, [rJOYP]
	ldh a, [rJOYP]
	ldh a, [rJOYP]
	call Wait7000
	vc_hook Unknown_network_reset
	call Wait7000
	ld a, JOYP_SGB_FINISH
	ldh [rJOYP], a
	ldh a, [rJOYP]
	ldh a, [rJOYP]
	ldh a, [rJOYP]
	call Wait7000
	call Wait7000
	ldh a, [rJOYP]
	and JOYP_SGB_MLT_REQ
	cp JOYP_SGB_MLT_REQ
	jr nz, .isSGB
	call SendMltReq1Packet
	and a
	ret
.isSGB
	call SendMltReq1Packet
	scf
	ret

SendMltReq1Packet:
	ld hl, MltReq1Packet
	call SendSGBPacket
	jp Wait7000

CopyGfxToSuperNintendoVRAM:
	di
	push de
	call DisableLCD
	ld a, $e4
	ldh [rBGP], a
	ld de, vChars1
	ld a, [wCopyingSGBTileData]
	and a
	jr z, .notCopyingTileData
	call CopySGBBorderTiles
	jr .next
.notCopyingTileData
	ld bc, 256 tiles
	call CopyData
.next
	ld hl, vBGMap0
	ld de, TILEMAP_WIDTH - SCREEN_WIDTH
	ld a, $80
	ld c, (256 + SCREEN_WIDTH - 1) / SCREEN_WIDTH ; enough rows to fit 256 tiles
.loop
	ld b, SCREEN_WIDTH
.innerLoop
	ld [hli], a
	inc a
	dec b
	jr nz, .innerLoop
	add hl, de
	dec c
	jr nz, .loop
	ld a, LCDC_DEFAULT
	ldh [rLCDC], a
	pop hl
	call SendSGBPacket
	xor a
	ldh [rBGP], a
	ei
	ret

Wait7000:
; Each loop takes 9 cycles so this routine actually waits 63000 cycles.
	ld de, 7000
.loop
	nop
	nop
	nop
	dec de
	ld a, d
	or e
	jr nz, .loop
	ret

SendSGBPackets:
	ld a, [wOnCGB]
	and a
	jr z, .notCGB
	call ApplyCGBPalettes
	ret
.notCGB
	push de
	call SendSGBPacket
	pop hl
	jp SendSGBPacket

; Apply a palette packet (hl) and block packet (de) on Game Boy Color.
; Ported Gold palette model: fill wBGPals1/wOBPals1, copy them to the
; buffered wBGPals2/wOBPals2, and let VBlank copy the buffer to the hardware.
DEF TOWN EQU 1
DEF ROUTE EQU 2
DEF PAL_BG_TEXT EQU 7

; Scratch bytes in WRAM bank 2 for the fade engine.
DEF wFadeModeB2 EQU $D100
DEF wFadeLevelB2 EQU $D101
DEF wFadeLoB2 EQU $D102
DEF wFadeHiB2 EQU $D103
DEF wFadeRB2 EQU $D104
DEF wFadeGB2 EQU $D105
DEF wFadeBB2 EQU $D106

; Select WRAM bank 2 for the palette buffers. Game WRAM lives in bank 1, so
; VBlank interrupts are masked while bank 2 is selected.
MACRO PAL_BANK_ON
	ldh a, [rIE]
	push af
	xor a
	ldh [rIE], a
	ld a, 2
	ldh [rSVBK], a
ENDM

MACRO PAL_BANK_OFF
	ld a, 1
	ldh [rSVBK], a
	pop af
	ldh [rIE], a
ENDM


ApplyCGBPalettes::
	ld a, [wOnCGB]
	and a
	ret z
	push de
	ld a, [wDefaultPaletteCommand]
	cp SET_PAL_OVERWORLD
	jr nz, .usePacket
	call LoadGoldMapPals
	jr .palettesReady
.usePacket
	xor a
	ld [wMapPaletteActive], a
	call LoadCGBPalettesFromPacket
.palettesReady
	call SetTextPaletteSlot7
	pop hl
	call ApplyCGBBlockPacket
	call ApplyBattleCGBAttributes
	call ApplyCGBMapAttributes
	call ApplyPals
	ld a, 1
	ldh [hCGBPalUpdate], a
	ret

; Palette 7 is always the white-background, black-text palette. Text box and
; menu attributes point to it, and it must not depend on the current packet.
SetTextPaletteSlot7:
	PAL_BANK_ON
	ld hl, WhiteTextPal
	ld de, wBGPals1 + 7 * PAL_SIZE
	ld c, PAL_SIZE
.copyPal
	ld a, [hli]
	ld [de], a
	inc de
	dec c
	jr nz, .copyPal
	PAL_BANK_OFF
	ret

WhiteTextPal:
	RGB 31,31,31, 31,31,31, 31,31,31, 00,00,00

; Battle palette slot 7 is the white text palette. The SGB block packet can
; only name palettes 0-3, so split the bottom text box box here on CGB.
ApplyBattleCGBAttributes:
	ld a, [wDefaultPaletteCommand]
	cp SET_PAL_BATTLE
	jr z, .battle
	cp SET_PAL_BATTLE_BLACK
	ret nz
.battle
	call SetTextPaletteSlot7
	ldh a, [rLCDC]
	and LCDC_ON
	push af
	jr z, .lcdOff
	call DisableLCD
.lcdOff
	ld a, 1
	ldh [rVBK], a
	ld b, 0
	ld c, 19
	ld d, 12
	ld e, 17
	ld a, PAL_BG_TEXT
	call CGBSetRect
	xor a
	ldh [rVBK], a
	pop af
	and a
	ret z
	call EnableLCD
	ret


; Gold GBC map palettes: 8 BG palettes, 8 OB palettes, and per-map attribute map.
; Must be called with rSVBK = 1.
LoadGoldMapPals:
	ldh a, [hLoadedROMBank]
	push af
	ld a, BANK(GoldMapGroupTable)
	ldh [hLoadedROMBank], a
	ld [rROMB], a
	ld a, [wCurMap]
	ld e, a
	ld a, [wCurMap + 1]
	ld d, a
	ld hl, GoldMapGroupTable
	add hl, de
	ld a, [hl]
	ld [wMapGroup], a
	ld hl, GoldMapEnvironmentTable
	add hl, de
	ld a, [hl]
	and 7
	ld [wMapEnvironment], a
	ld a, [wCurMapTileset]
	add a
	ld e, a
	ld d, 0
	ld hl, GoldTilesetPaletteMapTable
	add hl, de
	ld a, [hli]
	ld [wMapPaletteMapPtr], a
	ld a, [hl]
	ld [wMapPaletteMapPtr + 1], a
	ld a, 1
	ld [wMapPaletteActive], a
; Load the eight BG palettes from the environment and day colors.
	ld a, [wMapEnvironment]
	and 7
	add a
	add a
	add a
	add a
	add a
	add 8 ; daytime offset in Gold environment palette table
	ld e, a
	ld d, 0
	ld hl, GoldDayEnvironmentColors
	add hl, de
	ld b, 8
	PAL_BANK_ON
	ld de, wBGPals1
.envPalLoop
	ld a, [hli]
	push hl
	ld l, a
	ld h, 0
	add hl, hl
	add hl, hl
	add hl, hl
	push bc
	ld bc, GoldTilesetBGPalette
	add hl, bc
	pop bc
	ld c, PAL_SIZE
.copyPal
	ld a, [hli]
	ld [de], a
	inc de
	dec c
	jr nz, .copyPal
	pop hl
	dec b
	jr nz, .envPalLoop
	PAL_BANK_OFF
; Load day object palettes.
	ld hl, GoldMapObjectPals + 8 * PAL_SIZE
	PAL_BANK_ON
	ld de, wOBPals1
	ld c, 8 * PAL_SIZE
.obLoop
	ld a, [hli]
	ld [de], a
	inc de
	dec c
	jr nz, .obLoop
	PAL_BANK_OFF
; Towns and routes use the map group roof colors for palette 6.
	ld a, [wMapEnvironment]
	cp TOWN
	jr z, .roof
	cp ROUTE
	jr nz, .done
.roof
	ld a, [wMapGroup]
	cp 27
	jr c, .roofGroupOk
	ld a, 26
.roofGroupOk
	ld l, a
	ld h, 0
	add hl, hl
	add hl, hl
	add hl, hl
	ld de, GoldRoofPals
	add hl, de
	PAL_BANK_ON
	ld de, wBGPals1 + (6 * PAL_SIZE) + 2
	ld c, 4
.roofLoop
	ld a, [hli]
	ld [de], a
	inc de
	dec c
	jr nz, .roofLoop
	PAL_BANK_OFF
.done
	pop af
	ldh [hLoadedROMBank], a
	ld [rROMB], a
	ret

; Write the 20x18 BG palette attribute map from wMapPaletteMap and VRAM tiles.
ApplyCGBMapAttributes:
	ld a, [wMapPaletteActive]
	and a
	ret z
	ld a, [wOnCGB]
	and a
	ret z
	ldh a, [hLoadedROMBank]
	push af
	ld a, BANK(GoldMapGroupTable)
	ldh [hLoadedROMBank], a
	ld [rROMB], a
	call DisableLCD
	ld hl, vBGMap0
	ld de, vBGMap0
	ld b, SCREEN_HEIGHT
.attrRow
	ld c, SCREEN_WIDTH
.attrCol
	xor a
	ldh [rVBK], a
	ld a, [hli]
	call MapPaletteLookup
	push af
	ld a, 1
	ldh [rVBK], a
	pop af
	ld [de], a
	inc de
	dec c
	jr nz, .attrCol
	ld a, TILEMAP_WIDTH - SCREEN_WIDTH
	add e
	ld e, a
	jr nc, .noCarryD
	inc d
.noCarryD
	ld a, TILEMAP_WIDTH - SCREEN_WIDTH
	add l
	ld l, a
	jr nc, .noCarryH
	inc h
.noCarryH
	dec b
	jr nz, .attrRow
	xor a
	ldh [rVBK], a
	call EnableLCD
	pop af
	ldh [hLoadedROMBank], a
	ld [rROMB], a
	ret

; Restore the map attribute map after a text box or menu closes.
RestoreMapAttributes::
	ldh a, [hCGB]
	and a
	ret z
	ld a, [wMapPaletteActive]
	and a
	ret z
	jp ApplyCGBMapAttributes

; Mark a text box or menu rectangle with PAL_BG_TEXT in VRAM bank 1.
; Input: hl = offset into the 20-wide wTileMap, b = height, c = width.
SetTextRegionAttrs::
	ldh a, [hCGB]
	and a
	ret z
	push bc
; Turn the 20-wide tile offset into y in hl and x in de.
	ld e, l
	ld d, h
	ld hl, 0
.divLoop
	ld a, d
	and a
	jr nz, .sub20
	ld a, e
	cp 20
	jr c, .divDone
.sub20
	ld a, e
	sub 20
	ld e, a
	jr nc, .noBorrow
	dec d
.noBorrow
	inc hl
	jr .divLoop
.divDone
; hl = y * 32 + x + vBGMap0
	add hl, hl
	add hl, hl
	add hl, hl
	add hl, hl
	add hl, hl
	add hl, de
	ld de, vBGMap0
	add hl, de
	pop bc
	ld a, b
	ld [wTextAttrHeight], a
	ld a, c
	ld [wTextAttrWidth], a
	ldh a, [rLCDC]
	and LCDC_ON
	push af
	jr z, .lcdOff
	call DisableLCD
.lcdOff
	ld a, 1
	ldh [rVBK], a
; de = vBGMap1 attribute map at vBGMap0 + $400.
	ld a, h
	add 4
	ld d, a
	ld e, l
	ld a, [wTextAttrHeight]
	ld b, a
.rowLoop
	ld a, [wTextAttrWidth]
	ld c, a
.colLoop
	ld a, PAL_BG_TEXT
	ld [hli], a
	ld [de], a
	inc de
	dec c
	jr nz, .colLoop
; Advance both pointers to the next 32-wide row.
	ld a, [wTextAttrWidth]
	ld c, a
	ld a, 32
	sub c
	ld c, a
	ld a, l
	add c
	ld l, a
	jr nc, .noCarryL
	inc h
.noCarryL
	ld a, e
	add c
	ld e, a
	jr nc, .noCarryE
	inc d
.noCarryE
	dec b
	jr nz, .rowLoop
	xor a
	ldh [rVBK], a
	pop af
	and a
	ret z
	call EnableLCD
	ret

ScheduleNorthRowRedraw::
	hlcoord 0, 0
	call CopyToRedrawRowOrColumnSrcTiles
	ld a, [wMapViewVRAMPointer]
	ldh [hRedrawRowOrColumnDest], a
	ld a, [wMapViewVRAMPointer + 1]
	ldh [hRedrawRowOrColumnDest + 1], a
	ld a, REDRAW_ROW
	ldh [hRedrawRowOrColumnMode], a
	ret

CopyToRedrawRowOrColumnSrcTiles::
	ld de, wRedrawRowOrColumnSrcTiles
	ld c, 2 * SCREEN_WIDTH
.loop
	ld a, [hli]
	ld [de], a
	inc de
	dec c
	jr nz, .loop
	call FillRedrawAttrs
	ret

ScheduleSouthRowRedraw::
	hlcoord 0, 16
	call CopyToRedrawRowOrColumnSrcTiles
	ld a, [wMapViewVRAMPointer]
	ld l, a
	ld a, [wMapViewVRAMPointer + 1]
	ld h, a
	ld bc, $200
	add hl, bc
	ld a, h
	and $03
	or $98
	ldh [hRedrawRowOrColumnDest + 1], a
	ld a, l
	ldh [hRedrawRowOrColumnDest], a
	ld a, REDRAW_ROW
	ldh [hRedrawRowOrColumnMode], a
	ret

ScheduleEastColumnRedraw::
	hlcoord 18, 0
	call ScheduleColumnRedrawHelper
	ld a, [wMapViewVRAMPointer]
	ld c, a
	and $e0
	ld b, a
	ld a, c
	add 18
	and $1f
	or b
	ldh [hRedrawRowOrColumnDest], a
	ld a, [wMapViewVRAMPointer + 1]
	ldh [hRedrawRowOrColumnDest + 1], a
	ld a, REDRAW_COL
	ldh [hRedrawRowOrColumnMode], a
	ret

ScheduleColumnRedrawHelper::
	ld de, wRedrawRowOrColumnSrcTiles
	ld c, SCREEN_HEIGHT
.loop
	ld a, [hli]
	ld [de], a
	inc de
	ld a, [hl]
	ld [de], a
	inc de
	ld a, SCREEN_WIDTH - 1
	add l
	ld l, a
	jr nc, .noCarry
	inc h
.noCarry
	dec c
	jr nz, .loop
	call FillRedrawAttrs
	ret

ScheduleWestColumnRedraw::
	hlcoord 0, 0
	call ScheduleColumnRedrawHelper
	ld a, [wMapViewVRAMPointer]
	ldh [hRedrawRowOrColumnDest], a
	ld a, [wMapViewVRAMPointer + 1]
	ldh [hRedrawRowOrColumnDest + 1], a
	ld a, REDRAW_COL
	ldh [hRedrawRowOrColumnMode], a
	ret

; Input: a = tile ID. Output: a = palette number. Preserves bc, de, hl.
; Gold tileset palette maps pack two tiles per byte (low nibble = even tile,
; high nibble = odd tile). Bit 3 selects the map group's palette.
; Must be called with the Gold palette bank switched in.
MapPaletteLookup:
	push bc
	push de
	push hl
	ld c, a
	srl a
	ld h, 0
	ld l, a
	ld a, [wMapPaletteMapPtr]
	ld e, a
	ld a, [wMapPaletteMapPtr + 1]
	ld d, a
	add hl, de
	ld a, [hl]
	bit 0, c
	jr z, .lowerNibble
	swap a
.lowerNibble
	and $f
	bit 3, a
	jr z, .noMapGroup
	ld a, 6 ; PAL_BG_ROOF, from MapGroupPalettes
	jr .done
.noMapGroup
	and 7
.done
	pop hl
	pop de
	pop bc
	ret

; Write redraw attribute tiles during VBlank. b = 0 for column, 1 for row.
WriteRedrawRowOrColumnAttrs::
	ld a, b
	and a
	jr nz, .row
	ld hl, wRedrawRowOrColumnSrcAttrs
	ldh a, [hRedrawRowOrColumnDest]
	ld e, a
	ldh a, [hRedrawRowOrColumnDest + 1]
	ld d, a
	ld a, 1
	ldh [rVBK], a
	ld c, SCREEN_HEIGHT
.colLoop
	ld a, [hli]
	ld [de], a
	inc de
	ld a, [hli]
	ld [de], a
	ld a, TILEMAP_WIDTH - 1
	add e
	ld e, a
	jr nc, .colNoCarry
	inc d
.colNoCarry
	ld a, d
	and HIGH(TILEMAP_AREA - 1)
	or HIGH(vBGMap0)
	ld d, a
	dec c
	jr nz, .colLoop
	xor a
	ldh [rVBK], a
	ret
.row
	ld hl, wRedrawRowOrColumnSrcAttrs
	ldh a, [hRedrawRowOrColumnDest]
	ld e, a
	ldh a, [hRedrawRowOrColumnDest + 1]
	ld d, a
	ld a, 1
	ldh [rVBK], a
	push de
	call .half
	pop de
	ld a, TILEMAP_WIDTH
	add e
	ld e, a
	call .half
	xor a
	ldh [rVBK], a
	ret
.half
	ld c, SCREEN_WIDTH / 2
.halfLoop
	ld a, [hli]
	ld [de], a
	inc de
	ld a, [hli]
	ld [de], a
	ld a, e
	inc a
	and %11111
	ld b, a
	ld a, e
	and %11100000
	or b
	ld e, a
	dec c
	jr nz, .halfLoop
	ret

; Fill wRedrawRowOrColumnSrcAttrs for the scheduled row or column.
FillRedrawAttrs::
	ld a, [wMapPaletteActive]
	and a
	ret z
	ldh a, [hLoadedROMBank]
	push af
	ld a, BANK(GoldMapGroupTable)
	ldh [hLoadedROMBank], a
	ld [rROMB], a
	ld hl, wRedrawRowOrColumnSrcTiles
	ld de, wRedrawRowOrColumnSrcAttrs
	ld b, 2 * SCREEN_WIDTH
.loop
	ld a, [hli]
	call MapPaletteLookup
	ld [de], a
	inc de
	dec b
	jr nz, .loop
	pop af
	ldh [hLoadedROMBank], a
	ld [rROMB], a
	ret

; Fill wBGPals1 and wOBPals1 from the current SGB palette packet.
; Must be called with rSVBK = 1.
LoadCGBPalettesFromPacket:
	ld de, wBGPals1
	inc hl
	ld c, 4
.bgLoop
	ld a, [hl]
	push hl
	push bc
	call CopySuperPalToBuffer
	pop bc
	pop hl
	inc hl
	inc hl
	dec c
	jr nz, .bgLoop
; Sprites on the battle screen should use the player's monster palette.
; Other screens use palette slot 0 for objects.
	ld a, [wDefaultPaletteCommand]
	ld hl, wPalPacket + 1
	cp SET_PAL_BATTLE
	jr nz, .gotObjSlot
	ld hl, wPalPacket + 5
.gotObjSlot
	ld a, [hl]
	ld b, a
	ld de, wOBPals1
	ld c, 1
.objLoop
	ld a, b
	call CopySuperPalToBuffer
	dec c
	jr nz, .objLoop
; Give the battle backsprite a pure white color 0 so no colored box shows.
	ld a, [wDefaultPaletteCommand]
	cp SET_PAL_BATTLE
	jr z, .whiteBackColor0
	cp SET_PAL_BATTLE_BLACK
	ret nz
.whiteBackColor0
	PAL_BANK_ON
	ld hl, wOBPals1
	ld a, $ff
	ld [hli], a
	ld a, $7f
	ld [hl], a
	PAL_BANK_OFF
	ret

; Input: a = SGB palette ID; de = destination in palette buffer.
; Copies 4 BGR555 colors and advances de by one palette. Preserves bc.
CopySuperPalToBuffer:
	push bc
	push de
	call GetCGBPalettePtr
	pop de
	PAL_BANK_ON
	ld c, PAL_SIZE
.loop
	ld a, [hli]
	ld [de], a
	inc de
	dec c
	jr nz, .loop
	PAL_BANK_OFF
	pop bc
	ret

; Copy wBGPals1 and wOBPals1 to the VBlank buffer. Must be called with rSVBK = 1.
ApplyPals::
	PAL_BANK_ON
	ld hl, wBGPals1
	ld de, wBGPals2
	ld c, 16 * PAL_SIZE
.loop
	ld a, [hli]
	ld [de], a
	inc de
	dec c
	jr nz, .loop
	PAL_BANK_OFF
	ret

; Reset the normal DMG palettes.
; On GBC, palette buffers are independent of the DMG registers.
PalNormal::
	ld a, %11100100 ; 3210
	ldh [rBGP], a
	ld a, %11010000 ; 3100
	ldh [rOBP0], a
	ldh [rOBP1], a
	ret

; White out the DMG registers.
; On GBC, never translate this into palette RAM. The GBC fade engine
; changes wBGPals2/wOBPals2 directly.
PalWhiteOut::
	xor a
	ldh [rBGP], a
	ldh [rOBP0], a
	ldh [rOBP1], a
	ret

; Write a DMG BGP value. On GBC this is only a DMG register write.
; It must not change wBGPals1 or wBGPals2.
DmgToCgbBGPals::
	ldh [rBGP], a
	ret

; Write DMG OBJ palette values. On GBC this is only a DMG register write.
; It must not change wOBPals1 or wOBPals2.
; e = OBP0 order, d = OBP1 order.
DmgToCgbObjPals::
	ld a, e
	ldh [rOBP0], a
	ld a, d
	ldh [rOBP1], a
	ret

; Clear attribute VRAM and fill the palette buffers with white.
; The VBlank palette flush uploads them when hCGBPalUpdate is set.
InitCGBPals::
	ld a, [wOnCGB]
	and a
	ret z
	ld a, 1
	ldh [rVBK], a
	ld hl, $8000
	ld bc, $2000
	xor a
	call FillMemory
	xor a
	ldh [rVBK], a
	PAL_BANK_ON
	ld hl, wBGPals1
	ld c, 32 * PAL_COLORS
.bufLoop
	ld a, $ff
	ld [hli], a
	ld a, $7f
	ld [hli], a
	dec c
	jr nz, .bufLoop
	PAL_BANK_OFF
	ld a, 1
	ldh [hCGBPalUpdate], a
	ret

; Input: a = SGB palette ID. Output: hl = address in SuperPalettes.
GetCGBPalettePtr:
	add a
	add a
	add a
	ld e, a
	ld d, 0
	ld hl, SuperPalettes
	add hl, de
	ret

; Reproduce the SGB ATTR_BLK regions in the CGB BG tile attribute maps.
; Input: hl = block packet (ATTR_BLK).
ApplyCGBBlockPacket:
	push hl
	ldh a, [rLCDC]
	and LCDC_ON
	push af
	jr z, .lcdOff
	call DisableLCD
.lcdOff
	ld a, 1
	ldh [rVBK], a
; Clear both attribute maps. Palette 0 is the default for every screen tile.
	ld hl, $9800
	ld bc, $800
	xor a
	call FillMemory
	pop af
	pop hl
	push af
	inc hl
	ld b, [hl]
	inc hl
.recordLoop
	ld a, b
	and a
	jr z, .recordsDone
	push bc
	push hl
; Inside region (mask bit 0).
	pop hl
	push hl
	ld a, [hl]
	bit 0, a
	jr z, .noInside
	call CGBLoadRecord
	and 3
	push af
	inc b
	dec c
	inc d
	dec e
	ld a, b
	cp c
	jr c, .insideY
	jr nz, .insideSkip
.insideY
	ld a, d
	cp e
	jr c, .insideDo
	jr nz, .insideSkip
.insideDo
	pop af
	call CGBSetRect
	jr .noInside
.insideSkip
	pop af
.noInside
; Border region (mask bit 1): x1..x2, y1..y2 inclusive.
	pop hl
	push hl
	ld a, [hl]
	bit 1, a
	jr z, .noBorder
	call CGBLoadRecord
	srl a
	srl a
	and 3
	call CGBSetRect
.noBorder
; Outside region (mask bit 2).
	pop hl
	push hl
	ld a, [hl]
	bit 2, a
	jr z, .noOutside
	call CGBLoadRecord
	swap a
	and 3
	ld b, 0
	ld c, 19
	ld d, 0
	ld e, 17
	call CGBSetRect
	pop hl
	push hl
	call CGBLoadRecord
	srl a
	srl a
	and 3
	call CGBSetRect
.noOutside
	pop hl
	ld bc, 6
	add hl, bc
	pop bc
	dec b
	jr .recordLoop
.recordsDone
	pop af
	ld b, a
	xor a
	ldh [rVBK], a
	ld a, b
	and a
	ret z
	call EnableLCD
	ret

; Input: hl = record pointer. Output: b=x1, c=x2, d=y1, e=y2, a=palette byte.
CGBLoadRecord:
	inc hl
	ld a, [hli]
	push af
	ld a, [hli]
	ld b, a
	ld a, [hli]
	ld d, a
	ld a, [hli]
	ld c, a
	ld a, [hli]
	ld e, a
	pop af
	ret

; Fill rectangle b=x1, c=x2, d=y1, e=y2 (inclusive) with palette a.
CGBSetRect:
	and BG_PALETTE
	push af
	ld a, c
	sub b
	inc a
	push af
	ld a, e
	sub d
	inc a
	push af
; hl = vBGMap0 + y1 * 32 + x1
	ld l, d
	ld h, 0
	add hl, hl
	add hl, hl
	add hl, hl
	add hl, hl
	add hl, hl
	ld a, l
	add b
	ld l, a
	jr nc, .noCarry
	inc h
.noCarry
	ld bc, $9800
	add hl, bc
	push hl
	ld bc, $400
	add hl, bc
	ld d, h
	ld e, l
	pop hl
	pop af
	ld c, a
	pop af
	ld b, a
	pop af
.row
	push bc
.inner
	ld [hl], a
	ld [de], a
	inc hl
	inc de
	dec b
	jr nz, .inner
	pop bc
	push af
	ld a, 32
	sub b
	add l
	ld l, a
	jr nc, .noCarryL
	inc h
.noCarryL
	ld a, 32
	sub b
	add e
	ld e, a
	jr nc, .noCarryE
	inc d
.noCarryE
	pop af
	dec c
	jr nz, .row
	ret

; ---------------------------------------------------------------------------
; Fade routines (moved from home/fade.asm and extended for CGB)
; Call these through the thin wrappers in home/fade.asm.
; ---------------------------------------------------------------------------

Fade_LoadGBPal::
	ld a, [wOnCGB]
	and a
	ret nz ; CGB palettes are managed by the Gold palette buffers
	ld a, [wMapPalOffset]
	ld b, a
	ld hl, FadePal4
	ld a, l
	sub b
	ld l, a
	jr nc, .ok
	dec h
.ok
	ld a, [hli]
	ldh [rBGP], a
	ld a, [hli]
	ldh [rOBP0], a
	ld a, [hli]
	ldh [rOBP1], a
	ret

Fade_InFromBlack::
	ldh a, [hCGB]
	and a
	jr z, .dmg
	xor a
	ld [wFadeMode], a ; 0 = toward black
	ld a, 1
	ld [wFadeLevel], a
	jp FadeCGBInCommon
.dmg
	ld hl, FadePal1
	ld b, 4
	jr GBFadeIncCommon

Fade_OutToWhite::
	ldh a, [hCGB]
	and a
	jr z, .dmg
	ld a, 1
	ld [wFadeMode], a ; 1 = toward white
	ld a, 3
	ld [wFadeLevel], a
	jp FadeCGBOutCommon
.dmg
	ld hl, FadePal6
	ld b, 3
	jr GBFadeIncCommon

GBFadeIncCommon:
	ld a, [hli]
	ldh [rBGP], a
	ld a, [hli]
	ldh [rOBP0], a
	ld a, [hli]
	ldh [rOBP1], a
	ld c, 8
	call DelayFrames
	dec b
	jr nz, GBFadeIncCommon
	ret

Fade_OutToBlack::
	ldh a, [hCGB]
	and a
	jr z, .dmg
	xor a
	ld [wFadeMode], a
	ld a, 3
	ld [wFadeLevel], a
	jp FadeCGBOutCommon
.dmg
	ld hl, FadePal4 + 2
	ld b, 4
	jr GBFadeDecCommon

Fade_InFromWhite::
	ldh a, [hCGB]
	and a
	jr z, .dmg
	ld a, 1
	ld [wFadeMode], a
	ld a, 1
	ld [wFadeLevel], a
	jp FadeCGBInCommon
.dmg
	ld hl, FadePal7 + 2
	ld b, 3
	jr GBFadeDecCommon

GBFadeDecCommon:
	ld a, [hld]
	ldh [rOBP1], a
	ld a, [hld]
	ldh [rOBP0], a
	ld a, [hld]
	ldh [rBGP], a
	ld c, 8
	call DelayFrames
	dec b
	jr nz, GBFadeDecCommon
	ret

; GBC brightness fade engine.
; hFadeMode: 0 = darken toward $0000, 1 = lighten toward $7FFF.
; hFadeLevel: 4 = master palettes, 0 = black or white.
; Each step copies the master palettes in wBGPals1/wOBPals1 into
; wBGPals2/wOBPals2 with RGB555 channel scaling, then sets hCGBPalUpdate.
FadeCGBInCommon:
.loop
	call FadeCGBApplyLevel
	ld c, 8
	call DelayFrames
	ld a, [wFadeLevel]
	inc a
	ld [wFadeLevel], a
	cp 5
	jr nz, .loop
	ret

FadeCGBOutCommon:
.loop
	call FadeCGBApplyLevel
	ld c, 8
	call DelayFrames
	ld a, [wFadeLevel]
	and a
	ret z
	dec a
	ld [wFadeLevel], a
	jr .loop

FadeCGBApplyLevel:
	ld a, [wFadeMode]
	ld b, a
	ld a, [wFadeLevel]
	ld c, a
	PAL_BANK_ON
	ld a, b
	ld [wFadeModeB2], a
	ld a, c
	ld [wFadeLevelB2], a
	ld hl, wBGPals1
	ld de, wBGPals2
	ld c, 16 * PAL_COLORS
.colorLoop
	ld a, [hli]
	ld [wFadeLoB2], a
	ld a, [hli]
	ld [wFadeHiB2], a
; Red: bits 0-4 of the low byte.
	ld a, [wFadeLoB2]
	and $1f
	call FadeScaleChannel
	ld [wFadeRB2], a
; Green: low 3 bits in the low byte, high 2 bits in the high byte.
	ld a, [wFadeLoB2]
	rrca
	rrca
	rrca
	and $07
	ld b, a
	ld a, [wFadeHiB2]
	and $03
	add a
	add a
	add a
	or b
	call FadeScaleChannel
	ld [wFadeGB2], a
; Blue: bits 2-6 of the high byte.
	ld a, [wFadeHiB2]
	rrca
	rrca
	and $1f
	call FadeScaleChannel
	ld [wFadeBB2], a
; Pack the low byte: R | ((G & 7) << 5).
	ld a, [wFadeGB2]
	and $07
	swap a
	rlca
	ld b, a
	ld a, [wFadeRB2]
	and $1f
	or b
	ld [de], a
	inc de
; Pack the high byte: ((G >> 3) & 3) | (B << 2).
	ld a, [wFadeGB2]
	rrca
	rrca
	rrca
	and $03
	ld b, a
	ld a, [wFadeBB2]
	and $1f
	sla a
	sla a
	or b
	ld [de], a
	inc de
	dec c
	jr nz, .colorLoop
	PAL_BANK_OFF
	ld a, 1
	ldh [hCGBPalUpdate], a
	ret

; Scale one 5-bit color channel by wFadeLevel / 4.
; Input: a = channel (0-31). Output: a = scaled channel. Preserves bc, de.
; Must be called with WRAM bank 2 selected.
FadeScaleChannel:
	push bc
	push de
	ld e, a
	ld d, 0
	ld a, [wFadeModeB2]
	and a
	jr z, .dark
; Lighten: scale the distance from white (31 - channel).
	ld a, e
	cpl
	and $1f
	ld e, a
.dark
	ld a, [wFadeLevelB2]
	ld c, a
.mulLoop
	ld a, c
	and a
	jr z, .mulDone
	ld a, d
	add e
	ld d, a
	dec c
	jr .mulLoop
.mulDone
	srl d
	srl d
	ld a, [wFadeModeB2]
	and a
	ld a, d
	jr z, .done
	ld a, 31
	sub d
.done
	pop de
	pop bc
	ret

FadePal1: dc 3,3,3,3, 3,3,3,3, 3,3,3,3
FadePal2: dc 3,3,3,2, 3,3,3,2, 3,3,2,0
FadePal3: dc 3,3,2,1, 3,2,1,0, 3,2,1,0
FadePal4: dc 3,2,1,0, 3,1,0,0, 3,2,0,0
;              rBGP     rOBP0    rOBP1
FadePal5: dc 3,2,1,0, 3,1,0,0, 3,2,0,0
FadePal6: dc 2,1,0,0, 2,0,0,0, 2,1,0,0
FadePal7: dc 1,0,0,0, 1,0,0,0, 1,0,0,0
FadePal8: dc 0,0,0,0, 0,0,0,0, 0,0,0,0

CopySGBBorderTiles:
; SGB tile data is stored in a 4BPP planar format.
; Each tile is 32 bytes. The first 16 bytes contain bit planes 1 and 2, while
; the second 16 bytes contain bit planes 3 and 4.
; This function converts 2BPP planar data into this format by mapping
; 2BPP colors 0-3 to 4BPP colors 0-3. 4BPP colors 4-15 are not used.
	ld b, 128
.tileLoop
; Copy bit planes 1 and 2 of the tile data.
	ld c, TILE_SIZE
.copyLoop
	ld a, [hli]
	ld [de], a
	inc de
	dec c
	jr nz, .copyLoop

; Zero bit planes 3 and 4.
	ld c, 16
	xor a
.zeroLoop
	ld [de], a
	inc de
	dec c
	jr nz, .zeroLoop

	dec b
	jr nz, .tileLoop
	ret

INCLUDE "data/sgb/sgb_packets.asm"

INCLUDE "data/pokemon/palettes.asm"

INCLUDE "data/sgb/sgb_palettes.asm"

INCLUDE "data/sgb/sgb_border.asm"
