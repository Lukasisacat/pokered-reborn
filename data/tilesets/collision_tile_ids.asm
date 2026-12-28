MACRO coll_tiles
	IF _NARG
		db \# ; all args
	ENDC
	db -1 ; end
ENDM

Underground_Coll::
	coll_tiles $0b, $0c, $13, $15, $18

Overworld_Coll::
	coll_tiles $00, $10, $1b, $20, $21, $23, $2c, $2d, $2e, $30, $31, $33, $39, $3c, $3e, $52, $54, $58, $5b

RedsHouse1_Coll::
RedsHouse2_Coll::
	coll_tiles $01, $02, $03, $11, $12, $13, $14, $1c, $1a

Mart_Coll::
Pokecenter_Coll::
	coll_tiles $11, $1a, $1c, $3c, $5e

Dojo_Coll::
Gym_Coll::
	coll_tiles $11, $16, $19, $2b, $3c, $3d, $3f, $4a, $4c, $4d, $03

Forest_Coll::
	coll_tiles $1e, $20, $2e, $30, $34, $37, $39, $3a, $40, $51, $52, $5a, $5c, $5e, $5f

House_Coll::
	coll_tiles $01, $12, $14, $28, $32, $37, $44, $54, $5c

ForestGate_Coll::
Museum_Coll::
JohtoGate_Coll::
Gate_Coll::
	coll_tiles $01, $12, $14, $1a, $1c, $37, $38, $3b, $3c, $5e

Ship_Coll::
	coll_tiles $04, $0d, $17, $1d, $1e, $23, $34, $37, $39, $4a

ShipPort_Coll::
	coll_tiles $0a, $1a, $32, $3b

Cemetery_Coll::
	coll_tiles $01, $10, $13, $1b, $22, $42, $52

Interior_Coll::
	coll_tiles $04, $0f, $15, $1f, $3b, $45, $47, $55, $56

Cavern_Coll::
	coll_tiles $05, $15, $18, $1a, $20, $21, $22, $2a, $2d, $30

	coll_tiles ; unused

Lobby_Coll::
	coll_tiles $14, $17, $1a, $1c, $20, $38, $45

Mansion_Coll::
	coll_tiles $01, $05, $11, $12, $14, $1a, $1c, $2c, $53

Lab_Coll::
	coll_tiles $0c, $26, $16, $1e, $34, $37

Club_Coll::
	coll_tiles $0f, $1a, $1f, $26, $28, $29, $2c, $2d, $2e, $2f, $41

Facility_Coll::
	coll_tiles $01, $10, $11, $13, $1b, $20, $21, $22, $30, $31, $32, $42, $43, $48, $52, $55, $58, $5e

Plateau_Coll::
	coll_tiles $1b, $23, $2c, $2d, $3b, $45

RadioTower_Coll::
	coll_tiles $01, $0c, $0d, $0e, $0f, $1c, $1d, $1e, $1f

Johto_Coll::
	coll_tiles $00, $03, $04, $27, $28, $29, $2a, $37, $38, $39, $3a, $40, $46, $47, $56, $57

JohtoModern_Coll::
	coll_tiles $00, $03, $04, $22, $27, $28, $2f, $37, $38, $39, $3a, $40, $45, $55, $57, $5b

PlayersRoom_Coll::
	coll_tiles $01, $0d, $1d, $2d, $30, $31, $32, $3d, $40, $41, $44, $45, $46, $4d, $50, $51, $54, $55, $56, $5d

JohtoTraditionalHouse_Coll::
JohtoHouse_Coll::
	coll_tiles $00, $05, $08, $09, $0a, $0b, $15, $17, $18, $19, $1a, $1b, $1c, $1e, $1f, $26, $27, $29, $2c, $34, $36, $39, $3a, $3b, $3c, $3d, $3e

JohtoPlayersHouse_Coll::
	coll_tiles $08, $09, $0f, $11, $18, $19, $22, $23, $24, $25, $2a, $2b, $32, $33, $34, $35, $3a, $3b, $52, $53

JohtoLab_Coll::
	coll_tiles $03, $04, $05, $06, $07, $0d, $0e, $0f, $13, $14, $15, $16, $17, $1a, $1b, $1c, $1d, $1e, $1f, $2a, $2b, $2c, $30, $31, $32, $33, $34, $35, $36, $3a, $3b, $3c, $3d, $3e, $3f, $49, $56, $57, $58, $59

JohtoMart_Coll::
	coll_tiles $09, $0a, $0c, $0d, $0e, $0f, $18, $19, $1a, $1c, $1d, $1e, $1f, $20, $21, $22, $23, $24, $25, $26, $27, $28, $29, $2a, $2b, $2d, $2e, $2f, $30, $31, $32, $33, $34, $35, $36, $37, $38, $39, $3b, $3c, $3d, $3e, $3f, $40, $41, $42, $43, $45, $49, $4a, $4b, $50, $51, $53, $54, $55, $5a, $5b, $5d, $5e, $5f

JohtoPokecenter_Coll::
	coll_tiles $02, $03, $0b, $0c, $0f, $1b, $24, $25, $30, $34, $35, $40, $41, $46, $47, $48, $49, $58, $59

JohtoTower_Coll::
	coll_tiles $01, $0a, $0b, $11, $1a, $1b, $20, $21, $2c, $2d, $2e, $2f, $31, $36, $37, $3c, $3d, $3f, $40, $41, $4a, $4b, $4c, $4d, $4f, $58, $59, $5a, $5b, $5c, $5d, $5e, $5f

JohtoEliteRoom_Coll::
	coll_tiles $00, $07, $08, $0b, $0c, $0d, $10, $12, $13, $17, $18, $1b, $1c, $1d, $20, $21, $22, $23, $30, $31, $32, $33, $3e, $3f, $55, $56, $57, $58

JohtoCave_Coll::
	coll_tiles $05, $07, $0a, $0b, $0c, $0d, $17, $1c, $1d, $24, $25, $27

JohtoRadioTower_Coll::
	coll_tiles $05, $06, $07, $08, $09, $0a, $0b, $10, $11, $13, $14, $15, $16, $17, $1a, $1b, $24, $34, $3a, $3b, $3f, $46, $47, $48, $49, $4a, $4b, $52, $53, $56, $57, $58, $59

JohtoFacility_Coll::
	coll_tiles $02, $03, $04, $05, $0a, $12, $13, $14, $15, $1a, $1b, $22, $25, $28, $29, $2a, $2b, $2c, $2d, $2f, $3a, $3d, $3f, $40, $41, $42, $50, $52, $53, $54, $57, $58, $59
