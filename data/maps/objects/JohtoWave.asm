OlivineCity_Object:
	db $35 ; border block

	def_warp_events
	warp_event 29,  3, OLIVINE_POKECENTER, 1
	warp_event 23,  3, OLIVINE_MART, 1
	warp_event 17,  7, OLIVINE_GYM, 1
	warp_event 25,  9, JOHTO_HOUSE_10, 1
	warp_event 31, 11, OLIVINE_LIGHTHOUSE, 1

	def_bg_events
	bg_event 30,  8, TEXT_OLIVINE_CITY_SIGN
	bg_event 24,  3, TEXT_OLIVINE_CITY_MART_SIGN
	bg_event 30,  3, TEXT_OLIVINE_CITY_POKECENTER_SIGN

	def_object_events
	object_event 32,  6, SPRITE_GRAMPS, STAY, DOWN, TEXT_OLIVINE_CITY_GRAMPS
	object_event 27, 12, SPRITE_GIRL, WALK, LEFT_RIGHT, TEXT_OLIVINE_CITY_GIRL
	object_event 23,  7, SPRITE_MIDDLE_AGED_MAN, STAY, RIGHT, TEXT_OLIVINE_CITY_MAN
	object_event  7, 12, SPRITE_FISHER, STAY, RIGHT, TEXT_OLIVINE_CITY_FISHER

	def_warps_to OLIVINE_CITY


CianwoodCity_Object:
	db $05 ; border block

	def_warp_events
	warp_event 15,  9, CIANWOOD_POKECENTER, 1
	warp_event 21,  5, CIANWOOD_MART, 1
	warp_event 21, 13, JOHTO_SCHOOL, 1
	warp_event  9,  5, CIANWOOD_PHARMACY, 1
	warp_event 10, 15, CIANWOOD_GYM, 1
	warp_event 31,  7, WHIRL_ISLANDS_1F, 1
	warp_event  4, 10, UNION_CAVE_1F, 1

	def_bg_events
	bg_event 19,  9, TEXT_CIANWOOD_CITY_SIGN
	bg_event 10,  9, TEXT_CIANWOOD_CITY_PHARMACY_SIGN
	bg_event 14, 15, TEXT_CIANWOOD_CITY_GYM_SIGN
	bg_event 29,  7, TEXT_CIANWOOD_CITY_WHIRL_SIGN
	bg_event  6, 10, TEXT_CIANWOOD_CITY_UNION_SIGN

	def_object_events
	object_event 21,  9, SPRITE_GRAMPS, STAY, DOWN, TEXT_CIANWOOD_CITY_GRAMPS
	object_event 15, 13, SPRITE_GIRL, WALK, UP_DOWN, TEXT_CIANWOOD_CITY_GIRL
	object_event  7,  9, SPRITE_LITTLE_BOY, STAY, RIGHT, TEXT_CIANWOOD_CITY_LITTLE_BOY
	object_event 31,  9, SPRITE_FISHER, STAY, DOWN, TEXT_CIANWOOD_CITY_FISHER

	def_warps_to CIANWOOD_CITY


MahoganyTown_Object:
	db $05 ; border block

	def_warp_events
	warp_event 31, 25, MAHOGANY_POKECENTER, 1
	warp_event  9, 17, MAHOGANY_MART, 1
	warp_event 30, 17, JOHTO_SCHOOL, 1
	warp_event  3, 15, JOHTO_HOUSE_10, 1
	warp_event 21, 29, MAHOGANY_GYM, 1
	warp_event 18, 17, JOHTO_HOUSE_12, 1

	def_bg_events
	bg_event 24, 20, TEXT_MAHOGANY_TOWN_SIGN
	bg_event 15, 17, TEXT_MAHOGANY_TOWN_GYM_SIGN
	bg_event 24,  8, TEXT_MAHOGANY_TOWN_SEALED_SIGN
	bg_event 27, 17, TEXT_MAHOGANY_TOWN_SCHOOL_SIGN

	def_object_events
	object_event 13, 16, SPRITE_FISHER, STAY, DOWN, TEXT_MAHOGANY_TOWN_FISHER
	object_event 28, 28, SPRITE_GIRL, WALK, LEFT_RIGHT, TEXT_MAHOGANY_TOWN_GIRL
	object_event 24, 14, SPRITE_MIDDLE_AGED_MAN, STAY, DOWN, TEXT_MAHOGANY_TOWN_MAN
	object_event 17, 20, SPRITE_GRAMPS, STAY, DOWN, TEXT_MAHOGANY_TOWN_GRAMPS
	object_event  5, 18, SPRITE_LITTLE_BOY, STAY, UP, TEXT_MAHOGANY_TOWN_LITTLE_BOY

	def_warps_to MAHOGANY_TOWN


BlackthornCity_Object:
	db $05 ; border block

	def_warp_events
	warp_event 23, 27, BLACKTHORN_POKECENTER, 1
	warp_event 29, 21, BLACKTHORN_MART, 1
	warp_event 23, 21, BLACKTHORN_GYM, 1
	warp_event 37,  7, DRAGON_DEN, 1
	warp_event  5,  5, ICE_PATH_1F, 1

	def_bg_events
	bg_event 15, 21, TEXT_BLACKTHORN_CITY_SIGN
	bg_event 38, 10, TEXT_BLACKTHORN_CITY_DEN_SIGN
	bg_event 21, 21, TEXT_BLACKTHORN_CITY_GYM_SIGN
	bg_event  2, 10, TEXT_BLACKTHORN_CITY_ICEPATH_SIGN
	bg_event 24, 27, TEXT_BLACKTHORN_CITY_POKECENTER_SIGN
	bg_event 30, 21, TEXT_BLACKTHORN_CITY_MART_SIGN

	def_object_events
	object_event 18, 15, SPRITE_GRAMPS, STAY, DOWN, TEXT_BLACKTHORN_CITY_GRAMPS1
	object_event 20, 21, SPRITE_GRAMPS, STAY, DOWN, TEXT_BLACKTHORN_CITY_GRAMPS2
	object_event 21, 29, SPRITE_GIRL, WALK, LEFT_RIGHT, TEXT_BLACKTHORN_CITY_GIRL
	object_event  9, 22, SPRITE_FISHER, WALK, LEFT_RIGHT, TEXT_BLACKTHORN_CITY_FISHER
	object_event 10, 14, SPRITE_ROCKET, STAY, DOWN, TEXT_BLACKTHORN_CITY_ROCKET

	def_warps_to BLACKTHORN_CITY


Route35_Object:
	db $05 ; border block

	def_warp_events
	warp_event  7, 39, JOHTO_HOUSE1, 1
	warp_event 17,  5, JOHTO_HOUSE2, 1

	def_bg_events
	bg_event  9, 43, TEXT_ROUTE_35_SIGN
	bg_event  3, 21, TEXT_ROUTE_35_TIPS_SIGN

	def_object_events
	object_event  6, 29, SPRITE_YOUNGSTER, STAY, DOWN, TEXT_ROUTE_35_YOUNGSTER
	object_event  5, 23, SPRITE_COOLTRAINER_M, STAY, LEFT, TEXT_ROUTE_35_COOLTRAINER_M
	object_event  7, 31, SPRITE_FISHER, STAY, DOWN, TEXT_ROUTE_35_FISHER
	object_event  4,  7, SPRITE_YOUNGSTER, WALK, LEFT_RIGHT, TEXT_ROUTE_35_WALKER

	def_warps_to ROUTE_35


NationalPark_Object:
	db $05 ; border block

	def_warp_events

	def_bg_events
	bg_event  5,  3, TEXT_NATIONAL_PARK_SIGN

	def_object_events
	object_event  9,  6, SPRITE_YOUNGSTER, STAY, LEFT, TEXT_NATIONAL_PARK_YOUNGSTER
	object_event 16,  8, SPRITE_GIRL, STAY, DOWN, TEXT_NATIONAL_PARK_GIRL

	def_warps_to NATIONAL_PARK


Route38_Object:
	db $05 ; border block

	def_warp_events

	def_bg_events
	bg_event 51,  7, TEXT_ROUTE_38_SIGN
	bg_event  3,  5, TEXT_ROUTE_38_TIPS_SIGN

	def_object_events
	object_event 50, 12, SPRITE_COOLTRAINER_M, STAY, DOWN, TEXT_ROUTE_38_COOLTRAINER_M
	object_event 15, 11, SPRITE_GIRL, WALK, LEFT_RIGHT, TEXT_ROUTE_38_GIRL
	object_event 25,  3, SPRITE_FISHER, STAY, UP, TEXT_ROUTE_38_FISHER

	def_warps_to ROUTE_38


Route39_Object:
	db $05 ; border block

	def_warp_events
	warp_event  7, 39, JOHTO_HOUSE1, 1
	warp_event 17,  5, JOHTO_HOUSE2, 1

	def_bg_events
	bg_event  9, 43, TEXT_ROUTE_39_SIGN
	bg_event  3, 21, TEXT_ROUTE_39_TIPS_SIGN

	def_object_events
	object_event  6, 29, SPRITE_YOUNGSTER, STAY, DOWN, TEXT_ROUTE_39_YOUNGSTER
	object_event  7, 31, SPRITE_FISHER, STAY, DOWN, TEXT_ROUTE_39_FISHER
	object_event  4,  7, SPRITE_COOLTRAINER_F, WALK, LEFT_RIGHT, TEXT_ROUTE_39_COOLTRAINER_F

	def_warps_to ROUTE_39


Route40_Object:
	db $05 ; border block

	def_warp_events

	def_bg_events
	bg_event 51,  7, TEXT_ROUTE_40_SIGN
	bg_event  3,  5, TEXT_ROUTE_40_TIPS_SIGN

	def_object_events
	object_event 50, 12, SPRITE_COOLTRAINER_M, STAY, DOWN, TEXT_ROUTE_40_COOLTRAINER_M
	object_event 27, 16, SPRITE_SUPER_NERD, STAY, DOWN, TEXT_ROUTE_40_SUPER_NERD
	object_event 15, 11, SPRITE_GIRL, WALK, LEFT_RIGHT, TEXT_ROUTE_40_GIRL

	def_warps_to ROUTE_40


Route41_Object:
	db $05 ; border block

	def_warp_events
	warp_event  7, 39, JOHTO_HOUSE1, 1
	warp_event 17,  5, JOHTO_HOUSE2, 1

	def_bg_events
	bg_event  9, 43, TEXT_ROUTE_41_SIGN
	bg_event  3, 21, TEXT_ROUTE_41_TIPS_SIGN

	def_object_events
	object_event  6, 29, SPRITE_GRAMPS, STAY, DOWN, TEXT_ROUTE_41_GRAMPS
	object_event  5, 23, SPRITE_COOLTRAINER_F, STAY, LEFT, TEXT_ROUTE_41_COOLTRAINER_F
	object_event  7, 31, SPRITE_FISHER, STAY, DOWN, TEXT_ROUTE_41_FISHER

	def_warps_to ROUTE_41


Route42_Object:
	db $05 ; border block

	def_warp_events

	def_bg_events
	bg_event 51,  7, TEXT_ROUTE_42_SIGN
	bg_event  3,  5, TEXT_ROUTE_42_TIPS_SIGN

	def_object_events
	object_event 50, 12, SPRITE_COOLTRAINER_M, STAY, DOWN, TEXT_ROUTE_42_COOLTRAINER_M
	object_event 13,  4, SPRITE_HIKER, STAY, DOWN, TEXT_ROUTE_42_HIKER
	object_event 15, 11, SPRITE_GIRL, WALK, LEFT_RIGHT, TEXT_ROUTE_42_GIRL

	def_warps_to ROUTE_42


Route43_Object:
	db $05 ; border block

	def_warp_events
	warp_event  7, 39, JOHTO_HOUSE1, 1
	warp_event 17,  5, JOHTO_HOUSE2, 1

	def_bg_events
	bg_event  9, 43, TEXT_ROUTE_43_SIGN
	bg_event  3, 21, TEXT_ROUTE_43_TIPS_SIGN

	def_object_events
	object_event  6, 29, SPRITE_YOUNGSTER, STAY, DOWN, TEXT_ROUTE_43_YOUNGSTER
	object_event  5, 23, SPRITE_GIRL, STAY, LEFT, TEXT_ROUTE_43_GIRL
	object_event  7, 31, SPRITE_FISHER, STAY, DOWN, TEXT_ROUTE_43_FISHER

	def_warps_to ROUTE_43


Route44_Object:
	db $05 ; border block

	def_warp_events

	def_bg_events
	bg_event 51,  7, TEXT_ROUTE_44_SIGN
	bg_event  3,  5, TEXT_ROUTE_44_TIPS_SIGN

	def_object_events
	object_event 50, 12, SPRITE_COOLTRAINER_M, STAY, DOWN, TEXT_ROUTE_44_COOLTRAINER_M
	object_event 13,  4, SPRITE_HIKER, STAY, DOWN, TEXT_ROUTE_44_HIKER
	object_event 25,  3, SPRITE_FISHER, STAY, UP, TEXT_ROUTE_44_FISHER

	def_warps_to ROUTE_44


Route45_Object:
	db $05 ; border block

	def_warp_events
	warp_event  7, 39, JOHTO_HOUSE1, 1
	warp_event 17,  5, JOHTO_HOUSE2, 1

	def_bg_events
	bg_event  9, 43, TEXT_ROUTE_45_SIGN
	bg_event  3, 21, TEXT_ROUTE_45_TIPS_SIGN

	def_object_events
	object_event  6, 29, SPRITE_YOUNGSTER, STAY, DOWN, TEXT_ROUTE_45_YOUNGSTER
	object_event  5, 23, SPRITE_COOLTRAINER_M, STAY, LEFT, TEXT_ROUTE_45_COOLTRAINER_M
	object_event  4,  7, SPRITE_GIRL, WALK, LEFT_RIGHT, TEXT_ROUTE_45_GIRL

	def_warps_to ROUTE_45


Route46_Object:
	db $05 ; border block

	def_warp_events
	warp_event  7, 39, JOHTO_HOUSE1, 1
	warp_event 17,  5, DARK_CAVE, 1

	def_bg_events
	bg_event  9, 43, TEXT_ROUTE_46_SIGN
	bg_event  3, 21, TEXT_ROUTE_46_TIPS_SIGN

	def_object_events
	object_event  6, 29, SPRITE_HIKER, STAY, DOWN, TEXT_ROUTE_46_HIKER
	object_event  5, 23, SPRITE_YOUNGSTER, STAY, LEFT, TEXT_ROUTE_46_YOUNGSTER
	object_event  7, 31, SPRITE_FISHER, STAY, DOWN, TEXT_ROUTE_46_FISHER

	def_warps_to ROUTE_46


LakeOfRage_Object:
	db $05 ; border block

	def_warp_events

	def_bg_events
	bg_event 51,  7, TEXT_LAKE_OF_RAGE_SIGN
	bg_event  3,  5, TEXT_LAKE_OF_RAGE_TIPS_SIGN

	def_object_events
	object_event 50, 12, SPRITE_FISHER, STAY, DOWN, TEXT_LAKE_OF_RAGE_FISHER
	object_event 13,  4, SPRITE_GRAMPS, STAY, DOWN, TEXT_LAKE_OF_RAGE_GRAMPS
	object_event 15, 11, SPRITE_LITTLE_BOY, WALK, LEFT_RIGHT, TEXT_LAKE_OF_RAGE_LITTLE_BOY

	def_warps_to LAKE_OF_RAGE


RuinsOfAlph_Object:
	db $05 ; border block

	def_warp_events

	def_bg_events
	bg_event  5,  3, TEXT_RUINS_OF_ALPH_SIGN

	def_object_events
	object_event  9,  6, SPRITE_SUPER_NERD, STAY, LEFT, TEXT_RUINS_OF_ALPH_SUPER_NERD
	object_event 16,  8, SPRITE_COOLTRAINER_F, STAY, DOWN, TEXT_RUINS_OF_ALPH_COOLTRAINER_F

	def_warps_to RUINS_OF_ALPH


DragonDen_Object:
	db $00 ; border block

	def_warp_events
	warp_event 10, 14, BLACKTHORN_CITY, 4

	def_bg_events

	def_object_events
	object_event 11,  3, SPRITE_GRAMPS, STAY, DOWN, TEXT_DRAGON_DEN_ELDER
	object_event  8,  6, SPRITE_COOLTRAINER_M, STAY, DOWN, TEXT_DRAGON_DEN_KEEPER

	def_warps_to DRAGON_DEN


IcePath1F_Object:
	db $00 ; border block

	def_warp_events
	warp_event 10, 14, BLACKTHORN_CITY, 5
	warp_event 10,  2, ICE_PATH_B1F, 1

	def_bg_events

	def_object_events
	object_event  8,  6, SPRITE_HIKER, STAY, DOWN, TEXT_ICE_PATH_1F_HIKER
	object_event 11,  6, SPRITE_COOLTRAINER_F, STAY, DOWN, TEXT_ICE_PATH_1F_COOLTRAINER_F

	def_warps_to ICE_PATH_1F


IcePathB1F_Object:
	db $00 ; border block

	def_warp_events
	warp_event 10, 14, ICE_PATH_1F, 2

	def_bg_events

	def_object_events
	object_event 11,  3, SPRITE_GRAMPS, STAY, DOWN, TEXT_ICE_PATH_B1F_GRAMPS
	object_event  8,  6, SPRITE_FISHER, STAY, DOWN, TEXT_ICE_PATH_B1F_FISHER

	def_warps_to ICE_PATH_B1F


WhirlIslands1F_Object:
	db $03 ; border block

	def_warp_events
	warp_event 17, 15, CIANWOOD_CITY, 6

	def_bg_events

	def_object_events
	object_event 14,  8, SPRITE_FISHER, STAY, RIGHT, TEXT_WHIRL_ISLANDS_1F_FISHER
	object_event  5,  2, SPRITE_ROCKET, STAY, DOWN, TEXT_WHIRL_ISLANDS_1F_ROCKET

	def_warps_to WHIRL_ISLANDS_1F


DarkCave_Object:
	db $03 ; border block

	def_warp_events
	warp_event 17, 15, ROUTE_46, 2

	def_bg_events

	def_object_events
	object_event 14,  8, SPRITE_HIKER, STAY, RIGHT, TEXT_DARK_CAVE_HIKER
	object_event  5,  2, SPRITE_ROCKET, STAY, DOWN, TEXT_DARK_CAVE_ROCKET

	def_warps_to DARK_CAVE


UnionCave1F_Object:
	db $03 ; border block

	def_warp_events
	warp_event 14, 35, CIANWOOD_CITY, 7
	warp_event 15, 35, CIANWOOD_CITY, 7
	warp_event 17, 11, UNION_CAVE_B1F, 1

	def_bg_events

	def_object_events
	object_event 20, 33, SPRITE_GRAMPS, STAY, UP, TEXT_UNION_CAVE_1F_GUARD
	object_event 16, 33, SPRITE_FISHER, STAY, UP, TEXT_UNION_CAVE_1F_FISHER

	def_warps_to UNION_CAVE_1F


UnionCaveB1F_Object:
	db $03 ; border block

	def_warp_events
	warp_event 17, 15, UNION_CAVE_1F, 3

	def_bg_events

	def_object_events
	object_event 14,  8, SPRITE_HIKER, STAY, RIGHT, TEXT_UNION_CAVE_B1F_HIKER
	object_event  5,  2, SPRITE_COOLTRAINER_M, STAY, DOWN, TEXT_UNION_CAVE_B1F_COOLTRAINER_M

	def_warps_to UNION_CAVE_B1F


OlivinePokecenter_Object:
	db $00 ; border block

	def_warp_events
	warp_event  3,  7, OLIVINE_CITY, 1
	warp_event  4,  7, OLIVINE_CITY, 1

	def_bg_events

	def_object_events
	object_event  3,  1, SPRITE_NURSE, STAY, DOWN, TEXT_OLIVINE_POKECENTER_NURSE
	object_event  2,  3, SPRITE_FISHER, STAY, UP, TEXT_OLIVINE_POKECENTER_SAILOR

	def_warps_to OLIVINE_POKECENTER


OlivineMart_Object:
	db $00 ; border block

	def_warp_events
	warp_event  2,  7, OLIVINE_CITY, 2
	warp_event  3,  7, OLIVINE_CITY, 2

	def_bg_events

	def_object_events
	object_event  1,  3, SPRITE_CLERK, STAY, RIGHT, TEXT_OLIVINE_MART_CLERK
	object_event  2,  5, SPRITE_YOUNGSTER, STAY, DOWN, TEXT_OLIVINE_MART_YOUNGSTER

	def_warps_to OLIVINE_MART


OlivineGym_Object:
	db $03 ; border block

	def_warp_events
	warp_event  4, 15, OLIVINE_CITY, 3
	warp_event  5, 15, OLIVINE_CITY, 3

	def_bg_events

	def_object_events
	object_event  5,  1, SPRITE_COOLTRAINER_F, STAY, DOWN, TEXT_OLIVINE_GYM_LEADER
	object_event  7,  6, SPRITE_YOUNGSTER, STAY, LEFT, TEXT_OLIVINE_GYM_TRAINER
	object_event  7, 13, SPRITE_GYM_GUIDE, STAY, DOWN, TEXT_OLIVINE_GYM_GUIDE

	def_warps_to OLIVINE_GYM


OlivineLighthouse_Object:
	db $00 ; border block

	def_warp_events
	warp_event  9, 15, OLIVINE_CITY, 5
	warp_event 10, 15, OLIVINE_CITY, 5

	def_bg_events

	def_object_events
	object_event 11,  3, SPRITE_GRAMPS, STAY, DOWN, TEXT_OLIVINE_LIGHTHOUSE_KEEPER

	def_warps_to OLIVINE_LIGHTHOUSE


CianwoodPokecenter_Object:
	db $00 ; border block

	def_warp_events
	warp_event  3,  7, CIANWOOD_CITY, 1
	warp_event  4,  7, CIANWOOD_CITY, 1

	def_bg_events

	def_object_events
	object_event  3,  1, SPRITE_NURSE, STAY, DOWN, TEXT_CIANWOOD_POKECENTER_NURSE
	object_event  2,  3, SPRITE_GRAMPS, STAY, UP, TEXT_CIANWOOD_POKECENTER_GRAMPS

	def_warps_to CIANWOOD_POKECENTER


CianwoodMart_Object:
	db $00 ; border block

	def_warp_events
	warp_event  2,  7, CIANWOOD_CITY, 2
	warp_event  3,  7, CIANWOOD_CITY, 2

	def_bg_events

	def_object_events
	object_event  1,  3, SPRITE_CLERK, STAY, RIGHT, TEXT_CIANWOOD_MART_CLERK
	object_event  2,  5, SPRITE_GIRL, STAY, DOWN, TEXT_CIANWOOD_MART_GIRL

	def_warps_to CIANWOOD_MART


CianwoodGym_Object:
	db $03 ; border block

	def_warp_events
	warp_event  4, 15, CIANWOOD_CITY, 5
	warp_event  5, 15, CIANWOOD_CITY, 5

	def_bg_events

	def_object_events
	object_event  5,  1, SPRITE_HIKER, STAY, DOWN, TEXT_CIANWOOD_GYM_LEADER
	object_event  7,  6, SPRITE_YOUNGSTER, STAY, LEFT, TEXT_CIANWOOD_GYM_TRAINER
	object_event  7, 13, SPRITE_GYM_GUIDE, STAY, DOWN, TEXT_CIANWOOD_GYM_GUIDE

	def_warps_to CIANWOOD_GYM


CianwoodPharmacy_Object:
	db $00 ; border block

	def_warp_events
	warp_event  2,  7, CIANWOOD_CITY, 4
	warp_event  3,  7, CIANWOOD_CITY, 4

	def_bg_events

	def_object_events
	object_event  2,  3, SPRITE_GRAMPS, STAY, RIGHT, TEXT_CIANWOOD_PHARMACY_PHARMACIST

	def_warps_to CIANWOOD_PHARMACY


MahoganyPokecenter_Object:
	db $00 ; border block

	def_warp_events
	warp_event  3,  7, MAHOGANY_TOWN, 1
	warp_event  4,  7, MAHOGANY_TOWN, 1

	def_bg_events

	def_object_events
	object_event  3,  1, SPRITE_NURSE, STAY, DOWN, TEXT_MAHOGANY_POKECENTER_NURSE
	object_event  2,  3, SPRITE_FISHER, STAY, UP, TEXT_MAHOGANY_POKECENTER_FISHER

	def_warps_to MAHOGANY_POKECENTER


MahoganyMart_Object:
	db $00 ; border block

	def_warp_events
	warp_event  2,  7, MAHOGANY_TOWN, 2
	warp_event  3,  7, MAHOGANY_TOWN, 2

	def_bg_events

	def_object_events
	object_event  1,  3, SPRITE_CLERK, STAY, RIGHT, TEXT_MAHOGANY_MART_CLERK
	object_event  2,  5, SPRITE_FISHER, STAY, DOWN, TEXT_MAHOGANY_MART_FISHER

	def_warps_to MAHOGANY_MART


MahoganyGym_Object:
	db $03 ; border block

	def_warp_events
	warp_event  4, 15, MAHOGANY_TOWN, 5
	warp_event  5, 15, MAHOGANY_TOWN, 5

	def_bg_events

	def_object_events
	object_event  5,  1, SPRITE_GRAMPS, STAY, DOWN, TEXT_MAHOGANY_GYM_LEADER
	object_event  7,  6, SPRITE_COOLTRAINER_M, STAY, LEFT, TEXT_MAHOGANY_GYM_TRAINER
	object_event  7, 13, SPRITE_GYM_GUIDE, STAY, DOWN, TEXT_MAHOGANY_GYM_GUIDE

	def_warps_to MAHOGANY_GYM


BlackthornPokecenter_Object:
	db $00 ; border block

	def_warp_events
	warp_event  3,  7, BLACKTHORN_CITY, 1
	warp_event  4,  7, BLACKTHORN_CITY, 1

	def_bg_events

	def_object_events
	object_event  3,  1, SPRITE_NURSE, STAY, DOWN, TEXT_BLACKTHORN_POKECENTER_NURSE
	object_event  2,  3, SPRITE_YOUNGSTER, STAY, UP, TEXT_BLACKTHORN_POKECENTER_YOUNGSTER

	def_warps_to BLACKTHORN_POKECENTER


BlackthornMart_Object:
	db $00 ; border block

	def_warp_events
	warp_event  2,  7, BLACKTHORN_CITY, 2
	warp_event  3,  7, BLACKTHORN_CITY, 2

	def_bg_events

	def_object_events
	object_event  1,  3, SPRITE_CLERK, STAY, RIGHT, TEXT_BLACKTHORN_MART_CLERK
	object_event  2,  5, SPRITE_GRAMPS, STAY, DOWN, TEXT_BLACKTHORN_MART_GRAMPS

	def_warps_to BLACKTHORN_MART


BlackthornGym_Object:
	db $03 ; border block

	def_warp_events
	warp_event  4, 15, BLACKTHORN_CITY, 3
	warp_event  5, 15, BLACKTHORN_CITY, 3

	def_bg_events

	def_object_events
	object_event  5,  1, SPRITE_COOLTRAINER_F, STAY, DOWN, TEXT_BLACKTHORN_GYM_LEADER
	object_event  7,  6, SPRITE_YOUNGSTER, STAY, LEFT, TEXT_BLACKTHORN_GYM_TRAINER
	object_event  7, 13, SPRITE_GYM_GUIDE, STAY, DOWN, TEXT_BLACKTHORN_GYM_GUIDE

	def_warps_to BLACKTHORN_GYM


