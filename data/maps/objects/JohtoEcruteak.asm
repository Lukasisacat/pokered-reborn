Route37_Object:
	db $05 ; border block

	def_warp_events

	def_bg_events
	bg_event  5,  3, TEXT_ROUTE37_SIGN

	def_object_events
	object_event  9,  6, SPRITE_YOUNGSTER, STAY, LEFT, TEXT_ROUTE37_YOUNGSTER, OPP_YOUNGSTER, 26
	object_event 16,  8, SPRITE_YOUNGSTER, STAY, DOWN, TEXT_ROUTE37_BUG_CATCHER, OPP_BUG_CATCHER, 13

	def_warps_to ROUTE_37


EcruteakCity_Object:
	db $05 ; border block

	def_warp_events
	warp_event 23, 27, ECRUTEAK_POKECENTER_1F, 1
	warp_event 29, 21, ECRUTEAK_MART, 1
	warp_event 23, 21, DANCE_THEATER, 1
	warp_event 37,  7, TIN_TOWER_1F, 1
	warp_event  5,  5, BURNED_TOWER_1F, 1
	warp_event 13, 27, ECRUTEAK_GYM, 1

	def_bg_events
	bg_event 15, 21, TEXT_ECRUTEAKCITY_SIGN
	bg_event 38, 10, TEXT_ECRUTEAKCITY_TIN_TOWER_SIGN
	bg_event 21, 21, TEXT_ECRUTEAKCITY_DANCE_THEATER_SIGN
	bg_event  2, 10, TEXT_ECRUTEAKCITY_BURNED_TOWER_SIGN
	bg_event 24, 27, TEXT_ECRUTEAKCITY_POKECENTER_SIGN
	bg_event 30, 21, TEXT_ECRUTEAKCITY_MART_SIGN
	bg_event 14, 28, TEXT_ECRUTEAKCITY_GYM_SIGN

	def_object_events
	object_event 18, 15, SPRITE_GRAMPS, STAY, DOWN, TEXT_ECRUTEAKCITY_GRAMPS1
	object_event 20, 21, SPRITE_GRAMPS, STAY, DOWN, TEXT_ECRUTEAKCITY_GRAMPS2
	object_event 21, 29, SPRITE_GIRL, WALK, LEFT_RIGHT, TEXT_ECRUTEAKCITY_LASS
	object_event  9, 22, SPRITE_FISHER, WALK, LEFT_RIGHT, TEXT_ECRUTEAKCITY_FISHER
	object_event 10, 14, SPRITE_ROCKET, STAY, DOWN, TEXT_ECRUTEAKCITY_ROCKET

	def_warps_to ECRUTEAK_CITY


EcruteakPokecenter1F_Object:
	db $00 ; border block

	def_warp_events
	warp_event  3,  7, ECRUTEAK_CITY, 1
	warp_event  4,  7, ECRUTEAK_CITY, 1

	def_bg_events

	def_object_events
	object_event  3,  1, SPRITE_NURSE, STAY, DOWN, TEXT_ECRUTEAKPOKECENTER_NURSE
	object_event  7,  6, SPRITE_SUPER_NERD, STAY, DOWN, TEXT_ECRUTEAKPOKECENTER_POKEFAN_M
	object_event  1,  4, SPRITE_GIRL, STAY, DOWN, TEXT_ECRUTEAKPOKECENTER_COOLTRAINER_F

	def_warps_to ECRUTEAK_POKECENTER_1F


EcruteakMart_Object:
	db $00 ; border block

	def_warp_events
	warp_event  2,  7, ECRUTEAK_CITY, 2
	warp_event  3,  7, ECRUTEAK_CITY, 2

	def_bg_events

	def_object_events
	object_event  1,  3, SPRITE_CLERK, STAY, RIGHT, TEXT_ECRUTEAKMART_CLERK
	object_event  5,  2, SPRITE_SUPER_NERD, WALK, LEFT_RIGHT, TEXT_ECRUTEAKMART_SUPER_NERD
	object_event  6,  6, SPRITE_GRANNY, STAY, UP, TEXT_ECRUTEAKMART_GRANNY

	def_warps_to ECRUTEAK_MART


DanceTheater_Object:
	db $00 ; border block

	def_warp_events
	warp_event  5, 13, ECRUTEAK_CITY, 3
	warp_event  6, 13, ECRUTEAK_CITY, 3

	def_bg_events

	def_object_events
	object_event  2,  1, SPRITE_BEAUTY, STAY, DOWN, TEXT_DANCETHEATER_KIMONO1
	object_event  6,  2, SPRITE_BEAUTY, STAY, DOWN, TEXT_DANCETHEATER_KIMONO2
	object_event  9,  1, SPRITE_BEAUTY, STAY, DOWN, TEXT_DANCETHEATER_KIMONO3
	object_event  7, 10, SPRITE_ROCKET, STAY, UP, TEXT_DANCETHEATER_ROCKET1, OPP_ROCKET, 19
	object_event 10, 10, SPRITE_ROCKET, STAY, LEFT, TEXT_DANCETHEATER_ROCKET2, OPP_ROCKET, 20
	object_event  3,  6, SPRITE_GRANNY, STAY, UP, TEXT_DANCETHEATER_GRANNY

	def_warps_to DANCE_THEATER


TinTower1F_Object:
	db $00 ; border block

	def_warp_events
	warp_event  9, 15, ECRUTEAK_CITY, 4
	warp_event 10, 15, ECRUTEAK_CITY, 4
	warp_event 10,  2, TIN_TOWER_2F, 1

	def_bg_events

	def_object_events
	object_event 11,  3, SPRITE_GRAMPS, STAY, DOWN, TEXT_TINTOWER1F_SAGE

	def_warps_to TIN_TOWER_1F


TinTower2F_Object:
	db $00 ; border block

	def_warp_events
	warp_event 10, 14, TIN_TOWER_1F, 3
	warp_event 10,  2, TIN_TOWER_3F, 1

	def_bg_events

	def_object_events

	def_warps_to TIN_TOWER_2F


EcruteakGym_Object:
	db $3 ; border block

	def_warp_events
	warp_event  4, 15, ECRUTEAK_CITY, 6
	warp_event  5, 15, ECRUTEAK_CITY, 6

	def_bg_events

	def_object_events
	object_event  5,  1, SPRITE_COOLTRAINER_M, STAY, DOWN, TEXT_ECRUTEAKGYM_MORTY
	object_event  7,  6, SPRITE_YOUNGSTER, STAY, LEFT, TEXT_ECRUTEAKGYM_TRAINER1
	object_event  2, 10, SPRITE_YOUNGSTER, STAY, RIGHT, TEXT_ECRUTEAKGYM_TRAINER2
	object_event  7, 13, SPRITE_GYM_GUIDE, STAY, DOWN, TEXT_ECRUTEAKGYM_GUIDE

	def_warps_to ECRUTEAK_GYM


BurnedTower1F_Object:
	db $00 ; border block

	def_warp_events
	warp_event  9, 15, ECRUTEAK_CITY, 5
	warp_event 10, 15, ECRUTEAK_CITY, 5

	def_bg_events

	def_object_events
	object_event  8,  3, SPRITE_FISHER, STAY, UP, TEXT_BURNEDTOWER1F_FISHER
	object_event 15,  2, SPRITE_POKE_BALL, STAY, NONE, TEXT_BURNEDTOWER1F_BURN_HEAL, BURN_HEAL
	object_event  7,  5, SPRITE_POKE_BALL, STAY, NONE, TEXT_BURNEDTOWER1F_X_SPEED, X_SPEED

	def_warps_to BURNED_TOWER_1F
