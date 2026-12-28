	object_const_def
	const_export JOHTOPOKECENTER_NURSE
	const_export JOHTOPOKECENTER_FISHER

JohtoPokecenter_Object:
	db $00 ; border block

	def_warp_events
	warp_event  3,  7, LAST_MAP, 1
	warp_event  4,  7, LAST_MAP, 1

	def_bg_events

	def_object_events
	object_event  3,  1, SPRITE_NURSE, STAY, DOWN, TEXT_JOHTOPOKECENTER_NURSE
	object_event  2,  3, SPRITE_FISHER, STAY, UP, TEXT_JOHTOPOKECENTER_FISHER

	def_warps_to JOHTO_POKECENTER_MAP


	object_const_def
	const_export JOHTOHOUSE1_MOM

JohtoHouse1_Object:
	db $00 ; border block

	def_warp_events
	warp_event  6,  7, LAST_MAP, 1
	warp_event  7,  7, LAST_MAP, 1

	def_bg_events

	def_object_events
	object_event  7,  3, SPRITE_MOM, STAY, LEFT, TEXT_JOHTOHOUSE1_MOM

	def_warps_to JOHTO_HOUSE1


	object_const_def
	const_export JOHTOMART_CLERK
	const_export JOHTOMART_YOUNGSTER

JohtoMart_Object:
	db $00 ; border block

	def_warp_events
	warp_event  2,  7, LAST_MAP, 2
	warp_event  3,  7, LAST_MAP, 2

	def_bg_events

	def_object_events
	object_event  1,  3, SPRITE_CLERK, STAY, RIGHT, TEXT_JOHTOMART_CLERK
	object_event  2,  5, SPRITE_YOUNGSTER, STAY, DOWN, TEXT_JOHTOMART_YOUNGSTER

	def_warps_to JOHTO_MART_MAP


	object_const_def
	const_export JOHTOHOUSE2_MOM
	const_export JOHTOHOUSE2_MRPOKEMON
	const_export JOHTOHOUSE2_OAK

JohtoHouse2_Object:
	db $00 ; border block

	def_warp_events
	warp_event  2,  7, LAST_MAP, 2
	warp_event  3,  7, LAST_MAP, 2

	def_bg_events

	def_object_events
	object_event  3,  5, SPRITE_GENTLEMAN, STAY, RIGHT, TEXT_JOHTOHOUSE2_MOM
	object_event  6,  5, SPRITE_OAK, STAY, UP, TEXT_JOHTOHOUSE2_MRPOKEMON

	def_warps_to JOHTO_HOUSE2


	object_const_def
	const_export JOHTOSCHOOL_EARL
	const_export JOHTOSCHOOL_YOUNGSTER1
	const_export JOHTOSCHOOL_GAMEBOY_KID1
	const_export JOHTOSCHOOL_GAMEBOY_KID2
	const_export JOHTOSCHOOL_YOUNGSTER2
	const_export JOHTOSCHOOL_NOTEBOOK

JohtoSchool_Object:
	db $00 ; border block

	def_warp_events
	warp_event  3, 15, LAST_MAP, 3
	warp_event  4, 15, LAST_MAP, 3

	def_bg_events

	def_object_events
	object_event  4,  2, SPRITE_FISHER, STAY, DOWN, TEXT_JOHTOSCHOOL_EARL
	object_event  2,  5, SPRITE_YOUNGSTER, STAY, UP, TEXT_JOHTOSCHOOL_YOUNGSTER1
	object_event  3, 11, SPRITE_GAMEBOY_KID, STAY, DOWN, TEXT_JOHTOSCHOOL_GAMEBOY_KID1
	object_event  4, 11, SPRITE_GAMEBOY_KID, STAY, LEFT, TEXT_JOHTOSCHOOL_GAMEBOY_KID2
	object_event  4,  7, SPRITE_YOUNGSTER, STAY, UP, TEXT_JOHTOSCHOOL_YOUNGSTER2
	object_event  2,  4, SPRITE_POKEDEX, STAY, DOWN, TEXT_JOHTOSCHOOL_NOTEBOOK

	def_warps_to JOHTO_SCHOOL
