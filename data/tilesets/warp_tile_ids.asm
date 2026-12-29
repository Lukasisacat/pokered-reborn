MACRO warp_tiles
	IF _NARG
		db \#
	ENDC
	db -1
ENDM

WarpTileIDPointers:
	table_width 2
	dw .OverworldWarpTileIDs
	dw .RedsHouse1WarpTileIDs
	dw .MartWarpTileIDs
	dw .ForestWarpTileIDs
	dw .RedsHouse2WarpTileIDs
	dw .DojoWarpTileIDs
	dw .PokecenterWarpTileIDs
	dw .GymWarpTileIDs
	dw .HouseWarpTileIDs
	dw .ForestGateWarpTileIDs
	dw .MuseumWarpTileIDs
	dw .UndergroundWarpTileIDs
	dw .GateWarpTileIDs
	dw .ShipWarpTileIDs
	dw .ShipPortWarpTileIDs
	dw .CemeteryWarpTileIDs
	dw .InteriorWarpTileIDs
	dw .CavernWarpTileIDs
	dw .LobbyWarpTileIDs
	dw .MansionWarpTileIDs
	dw .LabWarpTileIDs
	dw .ClubWarpTileIDs
	dw .FacilityWarpTileIDs
	dw .PlateauWarpTileIDs
	dw .RadioTowerWarpTileIDs
	dw .JohtoWarpTileIDs
	dw .JohtoModernWarpTileIDs
	dw .PlayersRoomWarpTileIDs
	dw .JohtoHouseWarpTileIDs
	dw .JohtoPlayersHouseWarpTileIDs
	dw .JohtoLabWarpTileIDs
	dw .JohtoMartWarpTileIDs
	dw .JohtoPokecenterWarpTileIDs
	dw .JohtoTowerWarpTileIDs
	dw .JohtoEliteRoomWarpTileIDs
	dw .JohtoCaveWarpTileIDs
	dw .JohtoRadioTowerWarpTileIDs
	dw .JohtoFacilityWarpTileIDs
	dw .JohtoTraditionalHouseWarpTileIDs
	dw .JohtoGateWarpTileIDs
	assert_table_length NUM_TILESETS


.OverworldWarpTileIDs:
	warp_tiles $1B, $58

.ForestGateWarpTileIDs:
.MuseumWarpTileIDs:
.GateWarpTileIDs:
	db $3B
	; fallthrough
.RedsHouse1WarpTileIDs:
.RedsHouse2WarpTileIDs:
	warp_tiles $1A, $1C

.MartWarpTileIDs:
.PokecenterWarpTileIDs:
	warp_tiles $5E

.ForestWarpTileIDs:
	warp_tiles $5A, $5C, $3A

.DojoWarpTileIDs:
.GymWarpTileIDs:
	warp_tiles $4A

.HouseWarpTileIDs:
	warp_tiles $54, $5C, $32

.ShipWarpTileIDs:
	warp_tiles $37, $39, $1E, $4A

.InteriorWarpTileIDs:
	warp_tiles $15, $55, $04

.CavernWarpTileIDs:
	warp_tiles $18, $1A, $22

.LobbyWarpTileIDs:
	warp_tiles $1A, $1C, $38

.MansionWarpTileIDs:
	warp_tiles $1A, $1C, $53

.LabWarpTileIDs:
	warp_tiles $34

.FacilityWarpTileIDs:
	db $43, $58, $20
	; fallthrough
.CemeteryWarpTileIDs:
	warp_tiles $1B, $13, $01
.UndergroundWarpTileIDs:
	warp_tiles $13

.PlateauWarpTileIDs:
	db $1B, $3B
	; fallthrough
.ShipPortWarpTileIDs:
.ClubWarpTileIDs:
	warp_tiles ; end

.RadioTowerWarpTileIDs:
	warp_tiles $0c, $0d, $0e, $0f, $17, $1c, $1d, $1e, $1f

.JohtoWarpTileIDs:
	warp_tiles $06, $07, $27, $28, $29, $2a, $2d, $37, $38, $39, $3a, $40, $46, $47

.JohtoModernWarpTileIDs:
	warp_tiles $06, $07, $27, $28, $29, $2a, $2d, $35, $37, $38, $39, $3a, $40, $46, $47

.PlayersRoomWarpTileIDs:
	warp_tiles ; end

.JohtoHouseWarpTileIDs:
	warp_tiles $04, $14

.JohtoPlayersHouseWarpTileIDs:
	warp_tiles $04, $14, $4c, $4d, $5c, $5d

.JohtoLabWarpTileIDs:
	warp_tiles $02, $12, $28, $29, $38, $39

.JohtoMartWarpTileIDs:
	warp_tiles $02, $03, $04, $05, $06, $07, $0b, $12, $13, $14, $15, $16, $17, $1b

.JohtoPokecenterWarpTileIDs:
	warp_tiles $44, $45, $50, $51, $54, $55

.JohtoTowerWarpTileIDs:
	warp_tiles $07, $08, $09, $0c, $0d, $0e, $0f, $17, $18, $19, $1a, $1b, $1c, $1d, $1e, $1f, $41

.JohtoEliteRoomWarpTileIDs:
	warp_tiles $04, $14

.JohtoCaveWarpTileIDs:
	warp_tiles $01, $22, $23, $28, $29, $32, $33, $38, $39

.JohtoRadioTowerWarpTileIDs:
	warp_tiles $02, $0c, $0d, $0e, $0f, $12, $1c, $1d, $1e, $1f

.JohtoFacilityWarpTileIDs:
	warp_tiles $27, $37

.JohtoTraditionalHouseWarpTileIDs:
	warp_tiles $04, $14, $50

.JohtoGateWarpTileIDs:
	warp_tiles
