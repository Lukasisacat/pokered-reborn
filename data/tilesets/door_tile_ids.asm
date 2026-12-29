DoorTileIDPointers:
	dbw OVERWORLD,   .OverworldDoorTileIDs
	dbw FOREST,      .ForestDoorTileIDs
	dbw MART,        .MartDoorTileIDs
	dbw HOUSE,       .HouseDoorTileIDs
	dbw FOREST_GATE, .TilesetMuseumDoorTileIDs
	dbw MUSEUM,      .TilesetMuseumDoorTileIDs
	dbw GATE,        .TilesetMuseumDoorTileIDs
	dbw SHIP,        .ShipDoorTileIDs
	dbw LOBBY,       .LobbyDoorTileIDs
	dbw MANSION,     .MansionDoorTileIDs
	dbw LAB,         .LabDoorTileIDs
	dbw FACILITY,    .FacilityDoorTileIDs
		dbw PLATEAU, .PlateauDoorTileIDs
	dbw JOHTO, .JohtoDoorTileIDs
	dbw JOHTO_MODERN, .JohtoModernDoorTileIDs
	dbw PLAYERS_ROOM, .PlayersRoomDoorTileIDs
	dbw JOHTO_HOUSE, .JohtoHouseDoorTileIDs
	dbw JOHTO_PLAYERS_HOUSE, .JohtoPlayersHouseDoorTileIDs
	dbw JOHTO_LAB, .JohtoLabDoorTileIDs
	dbw JOHTO_MART, .JohtoMartDoorTileIDs
	dbw JOHTO_POKECENTER, .JohtoPokecenterDoorTileIDs
	dbw JOHTO_TOWER, .JohtoTowerDoorTileIDs
	dbw JOHTO_ELITE_ROOM, .JohtoEliteRoomDoorTileIDs
	dbw JOHTO_CAVE, .JohtoCaveDoorTileIDs
	dbw JOHTO_RADIO_TOWER, .JohtoRadioTowerDoorTileIDs
	dbw JOHTO_FACILITY, .JohtoFacilityDoorTileIDs
	dbw JOHTO_TRADITIONAL_HOUSE, .JohtoTraditionalHouseDoorTileIDs
	dbw JOHTO_GATE, .JohtoGateDoorTileIDs
	db -1 ; end


MACRO door_tiles
	IF _NARG
		db \# ; all args
	ENDC
	db 0 ; end
ENDM

.OverworldDoorTileIDs:
	door_tiles $1B, $58

.ForestDoorTileIDs:
	door_tiles $3a

.MartDoorTileIDs:
	door_tiles $5e

.HouseDoorTileIDs:
	door_tiles $54

.TilesetMuseumDoorTileIDs:
	door_tiles $3b

.ShipDoorTileIDs:
	door_tiles $1e

.LobbyDoorTileIDs:
	door_tiles $1c, $38, $1a

.MansionDoorTileIDs:
	door_tiles $1a, $1c, $53

.LabDoorTileIDs:
	door_tiles $34

.FacilityDoorTileIDs:
	door_tiles $43, $58, $1b

.PlateauDoorTileIDs:
	door_tiles $3b, $1b

.JohtoDoorTileIDs:
	door_tiles $06, $07, $27, $28, $29, $2a, $2d, $37, $38, $39, $3a, $40, $46, $47

.JohtoModernDoorTileIDs:
	door_tiles $06, $07, $27, $28, $29, $2a, $2d, $35, $37, $38, $39, $3a, $40, $46, $47

.PlayersRoomDoorTileIDs:
	door_tiles

.JohtoHouseDoorTileIDs:
	door_tiles

.JohtoPlayersHouseDoorTileIDs:
	door_tiles

.JohtoLabDoorTileIDs:
	door_tiles

.JohtoMartDoorTileIDs:
	door_tiles

.JohtoPokecenterDoorTileIDs:
	door_tiles

.JohtoTowerDoorTileIDs:
	door_tiles $1a, $1b, $41

.JohtoEliteRoomDoorTileIDs:
	door_tiles

.JohtoCaveDoorTileIDs:
	door_tiles

.JohtoRadioTowerDoorTileIDs:
	door_tiles

.JohtoFacilityDoorTileIDs:
	door_tiles

.JohtoTraditionalHouseDoorTileIDs:
	door_tiles

.JohtoGateDoorTileIDs:
	door_tiles
