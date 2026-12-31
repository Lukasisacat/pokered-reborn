Route31_Object:
	db $05 ; border block

	def_warp_events
	warp_event  4,  6, ROUTE_31_VIOLET_GATE, 3
	warp_event  4,  7, ROUTE_31_VIOLET_GATE, 4

	def_bg_events
	bg_event  7,  5, TEXT_ROUTE31_SIGN
	bg_event 31,  5, TEXT_ROUTE31_DARK_CAVE_SIGN

	def_object_events
	object_event 17,  7, SPRITE_FISHER, STAY, DOWN, TEXT_ROUTE31_FISHER
	object_event  9,  5, SPRITE_YOUNGSTER, STAY, RIGHT, TEXT_ROUTE31_YOUNGSTER
	object_event 33,  8, SPRITE_COOLTRAINER_M, STAY, LEFT, TEXT_ROUTE31_COOLTRAINER_M, OPP_JR_TRAINER_M, 16
	object_event 18, 15, SPRITE_GIRL, STAY, DOWN, TEXT_ROUTE31_GIRL, OPP_LASS, 24

	def_warps_to ROUTE_31


VioletCity_Object:
	db $05 ; border block

	def_warp_events
	warp_event 31, 25, VIOLET_POKECENTER, 1
	warp_event  9, 17, VIOLET_MART, 1
	warp_event 30, 17, JOHTO_SCHOOL, 1
	warp_event  3, 15, VIOLET_HOUSE, 1
	warp_event 21, 29, SPROUT_TOWER_1F, 1
	warp_event 18, 17, VIOLET_GYM, 1
	warp_event 23,  5, VIOLET_HOUSE2, 1
	warp_event 39, 24, ROUTE_31_VIOLET_GATE, 1
	warp_event 39, 25, ROUTE_31_VIOLET_GATE, 2

	def_bg_events
	bg_event 24, 20, TEXT_VIOLETCITY_SIGN
	bg_event 15, 17, TEXT_VIOLETCITY_GYM_SIGN
	bg_event 24,  8, TEXT_VIOLETCITY_TOWER_SIGN
	bg_event 27, 17, TEXT_VIOLETCITY_SCHOOL_SIGN

	def_object_events
	object_event 13, 16, SPRITE_FISHER, STAY, DOWN, TEXT_VIOLETCITY_FISHER
	object_event 28, 28, SPRITE_GIRL, WALK, LEFT_RIGHT, TEXT_VIOLETCITY_GIRL
	object_event 24, 14, SPRITE_MIDDLE_AGED_MAN, STAY, DOWN, TEXT_VIOLETCITY_MIDDLE_AGED_MAN
	object_event 17, 20, SPRITE_GRAMPS, STAY, DOWN, TEXT_VIOLETCITY_GRAMPS
	object_event  5, 18, SPRITE_LITTLE_BOY, STAY, UP, TEXT_VIOLETCITY_LITTLE_BOY

	def_warps_to VIOLET_CITY


Route36_Object:
	db $05 ; border block

	def_warp_events

	def_bg_events
	bg_event 29,  1, TEXT_ROUTE36_TIPS1_SIGN
	bg_event 55,  7, TEXT_ROUTE36_SIGN
	bg_event 21,  7, TEXT_ROUTE36_TIPS2_SIGN
	bg_event 45, 11, TEXT_ROUTE36_RUINS_SIGN

	def_object_events
	object_event 46,  6, SPRITE_YOUNGSTER, STAY, LEFT, TEXT_ROUTE36_YOUNGSTER, OPP_YOUNGSTER, 26
	object_event 51,  8, SPRITE_COOLTRAINER_F, WALK, LEFT_RIGHT, TEXT_ROUTE36_COOLTRAINER_F, OPP_LASS, 26
	object_event 44,  9, SPRITE_SUPER_NERD, STAY, LEFT, TEXT_ROUTE36_SUPER_NERD
	object_event 20,  6, SPRITE_HIKER, STAY, DOWN, TEXT_ROUTE36_HIKER

	def_warps_to ROUTE_36


Route32_Object:
	db $05 ; border block

	def_warp_events
	warp_event 11, 73, JOHTO_POKECENTER_MAP, 1

	def_bg_events
	bg_event 13,  5, TEXT_ROUTE32_SIGN
	bg_event  9,  1, TEXT_ROUTE32_RUINS_SIGN
	bg_event 10, 84, TEXT_ROUTE32_UNION_SIGN
	bg_event 12, 73, TEXT_ROUTE32_POKECENTER_SIGN

	def_object_events
	object_event  8, 49, SPRITE_FISHER, STAY, DOWN, TEXT_ROUTE32_FISHER, OPP_FISHER, 16
	object_event 13, 23, SPRITE_YOUNGSTER, STAY, UP, TEXT_ROUTE32_YOUNGSTER, OPP_YOUNGSTER, 23
	object_event  4, 65, SPRITE_COOLTRAINER_M, WALK, LEFT_RIGHT, TEXT_ROUTE32_COOLTRAINER_M
	object_event  8, 11, SPRITE_GIRL, STAY, DOWN, TEXT_ROUTE32_GIRL

	def_warps_to ROUTE_32


Route33_Object:
	db $05 ; border block

	def_warp_events
	warp_event  0, 14, ROUTE_33_AZALEA_GATE, 3
	warp_event  0, 15, ROUTE_33_AZALEA_GATE, 4

	def_bg_events
	bg_event 11, 11, TEXT_ROUTE33_SIGN

	def_object_events
	object_event  6, 13, SPRITE_HIKER, STAY, DOWN, TEXT_ROUTE33_HIKER, OPP_HIKER, 16
	object_event 14,  8, SPRITE_YOUNGSTER, STAY, LEFT, TEXT_ROUTE33_YOUNGSTER, OPP_YOUNGSTER, 24
	object_event  5,  2, SPRITE_COOLTRAINER_F, STAY, DOWN, TEXT_ROUTE33_COOLTRAINER_F

	def_warps_to ROUTE_33


AzaleaTown_Object:
	db $05 ; border block

	def_warp_events
	warp_event 15,  9, AZALEA_POKECENTER, 1
	warp_event 21,  5, AZALEA_MART, 1
	warp_event 21, 13, AZALEA_HOUSE, 1
	warp_event  9,  5, AZALEA_KURT_HOUSE, 1
	warp_event 10, 15, AZALEA_GYM, 1
	warp_event 31,  7, SLOWPOKE_WELL_1F, 1
	warp_event 39, 14, ROUTE_33_AZALEA_GATE, 1
	warp_event 39, 15, ROUTE_33_AZALEA_GATE, 2
	warp_event  4, 10, ILEX_FOREST, 1

	def_bg_events
	bg_event 19,  9, TEXT_AZALEATOWN_SIGN
	bg_event 10,  9, TEXT_AZALEATOWN_HOUSE_SIGN
	bg_event 14, 15, TEXT_AZALEATOWN_GYM_SIGN
	bg_event 29,  7, TEXT_AZALEATOWN_WELL_SIGN
	bg_event  6, 10, TEXT_AZALEATOWN_ILEX_SIGN

	def_object_events
	object_event 21,  9, SPRITE_GRAMPS, STAY, DOWN, TEXT_AZALEATOWN_GRAMPS
	object_event 15, 13, SPRITE_GIRL, WALK, UP_DOWN, TEXT_AZALEATOWN_GIRL
	object_event  7,  9, SPRITE_LITTLE_BOY, STAY, RIGHT, TEXT_AZALEATOWN_LITTLE_BOY
	object_event 31,  9, SPRITE_FISHER, STAY, DOWN, TEXT_AZALEATOWN_FISHER

	def_warps_to AZALEA_TOWN


Route34_Object:
	db $05 ; border block

	def_warp_events
	warp_event 11, 14, ROUTE_34_DAYCARE, 1

	def_bg_events
	bg_event 12,  6, TEXT_ROUTE34_SIGN
	bg_event 13, 33, TEXT_ROUTE34_TIPS_SIGN
	bg_event 10, 13, TEXT_ROUTE34_DAYCARE_SIGN

	def_object_events
	object_event 13,  7, SPRITE_YOUNGSTER, STAY, DOWN, TEXT_ROUTE34_YOUNGSTER, OPP_YOUNGSTER, 25
	object_event 10, 26, SPRITE_GIRL, WALK, LEFT_RIGHT, TEXT_ROUTE34_GIRL, OPP_LASS, 25
	object_event 15, 16, SPRITE_GAMBLER, STAY, DOWN, TEXT_ROUTE34_GAMBLER
	object_event 16, 33, SPRITE_COOLTRAINER_M, STAY, DOWN, TEXT_ROUTE34_COOLTRAINER_M

	def_warps_to ROUTE_34


GoldenrodCity_Object:
	db $05 ; border block

	def_warp_events
	warp_event 15, 27, GOLDENROD_POKECENTER, 1
	warp_event 24, 27, GOLDENROD_MART, 1
	warp_event 24,  7, GOLDENROD_BIKE_SHOP, 1
	warp_event  5, 25, GOLDENROD_DEPT_STORE_1F, 1
	warp_event 33,  5, GOLDENROD_GYM, 1
	warp_event  5, 15, GOLDENROD_RADIO_TOWER_1F, 1
	warp_event 14, 21, GOLDENROD_FLOWER_SHOP, 1

	def_bg_events
	bg_event 10, 14, TEXT_GOLDENRODCITY_STATION_SIGN
	bg_event  4, 17, TEXT_GOLDENRODCITY_RADIO_SIGN
	bg_event 26, 27, TEXT_GOLDENRODCITY_DEPT_SIGN
	bg_event 26,  9, TEXT_GOLDENRODCITY_GYM_SIGN

	def_object_events
	object_event 17, 10, SPRITE_GIRL, WALK, LEFT_RIGHT, TEXT_GOLDENRODCITY_GIRL
	object_event 12, 16, SPRITE_MIDDLE_AGED_MAN, STAY, DOWN, TEXT_GOLDENRODCITY_MIDDLE_AGED_MAN
	object_event 11, 27, SPRITE_GRAMPS, WALK, LEFT_RIGHT, TEXT_GOLDENRODCITY_GRAMPS
	object_event 30, 17, SPRITE_LITTLE_GIRL, STAY, DOWN, TEXT_GOLDENRODCITY_LITTLE_GIRL
	object_event 20, 26, SPRITE_LITTLE_BOY, STAY, DOWN, TEXT_GOLDENRODCITY_LITTLE_BOY

	def_warps_to GOLDENROD_CITY
