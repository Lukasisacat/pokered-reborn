	object_const_def
	const_export CHERRYGROVEGUIDEHOUSE_GUIDE

CherrygroveGuideHouse_Object:
	db $00 ; border block

	def_warp_events
	warp_event  2,  7, CHERRYGROVE_CITY, 4
	warp_event  3,  7, CHERRYGROVE_CITY, 4

	def_bg_events

	def_object_events
	object_event  5,  2, SPRITE_GRAMPS,         STAY, DOWN, TEXT_CHERRYGROVEGUIDEHOUSE_GUIDE

	def_warps_to CHERRYGROVE_GUIDE_HOUSE


	object_const_def
	const_export CHERRYGROVEHOUSE_GIRL

CherrygroveHouse_Object:
	db $00 ; border block

	def_warp_events
	warp_event  2,  7, CHERRYGROVE_CITY, 5
	warp_event  3,  7, CHERRYGROVE_CITY, 5

	def_bg_events

	def_object_events
	object_event  5,  2, SPRITE_GIRL,           STAY, DOWN, TEXT_CHERRYGROVEHOUSE_GIRL

	def_warps_to CHERRYGROVE_HOUSE


	object_const_def
	const_export CHERRYGROVEACADEMY_TEACHER
	const_export CHERRYGROVEACADEMY_STUDENT

CherrygroveAcademy_Object:
	db $00 ; border block

	def_warp_events
	warp_event  3, 15, CHERRYGROVE_CITY, 3
	warp_event  4, 15, CHERRYGROVE_CITY, 3

	def_bg_events

	def_object_events
	object_event  2,  3, SPRITE_MIDDLE_AGED_MAN, STAY, DOWN, TEXT_CHERRYGROVEACADEMY_TEACHER
	object_event  5,  3, SPRITE_YOUNGSTER,      STAY, DOWN, TEXT_CHERRYGROVEACADEMY_STUDENT

	def_warps_to CHERRYGROVE_ACADEMY


	object_const_def
	const_export VIOLETHOUSE_GRANNY

VioletHouse_Object:
	db $00 ; border block

	def_warp_events
	warp_event  2,  7, VIOLET_CITY, 4
	warp_event  3,  7, VIOLET_CITY, 4

	def_bg_events

	def_object_events
	object_event  5,  2, SPRITE_GRANNY,         STAY, DOWN, TEXT_VIOLETHOUSE_GRANNY

	def_warps_to VIOLET_HOUSE


	object_const_def
	const_export VIOLETHOUSE2_GIRL

VioletHouse2_Object:
	db $00 ; border block

	def_warp_events
	warp_event  2,  7, VIOLET_CITY, 7
	warp_event  3,  7, VIOLET_CITY, 7

	def_bg_events

	def_object_events
	object_event  6,  2, SPRITE_LITTLE_GIRL,    STAY, DOWN, TEXT_VIOLETHOUSE2_GIRL

	def_warps_to VIOLET_HOUSE2


	object_const_def
	const_export AZALEAKURTHOUSE_KURT
	const_export AZALEAKURTHOUSE_YOUNGSTER

AzaleaKurtHouse_Object:
	db $00 ; border block

	def_warp_events
	warp_event  2,  7, AZALEA_TOWN, 4
	warp_event  3,  7, AZALEA_TOWN, 4

	def_bg_events

	def_object_events
	object_event  5,  2, SPRITE_GRAMPS,         STAY, DOWN, TEXT_AZALEAKURTHOUSE_KURT
	object_event  2,  5, SPRITE_YOUNGSTER,      STAY, DOWN, TEXT_AZALEAKURTHOUSE_YOUNGSTER

	def_warps_to AZALEA_KURT_HOUSE


	object_const_def
	const_export AZALEAHOUSE_LITTLE_BOY

AzaleaHouse_Object:
	db $00 ; border block

	def_warp_events
	warp_event  4,  7, AZALEA_TOWN, 3
	warp_event  5,  7, AZALEA_TOWN, 3

	def_bg_events

	def_object_events
	object_event  5,  2, SPRITE_LITTLE_BOY,     STAY, DOWN, TEXT_AZALEAHOUSE_LITTLE_BOY

	def_warps_to AZALEA_HOUSE


	object_const_def
	const_export GOLDENRODBIKESHOP_OWNER
	const_export GOLDENRODBIKESHOP_YOUNGSTER

GoldenrodBikeShop_Object:
	db $00 ; border block

	def_warp_events
	warp_event  2,  7, GOLDENROD_CITY, 3
	warp_event  3,  7, GOLDENROD_CITY, 3

	def_bg_events

	def_object_events
	object_event  4,  3, SPRITE_MIDDLE_AGED_MAN, STAY, DOWN, TEXT_GOLDENRODBIKESHOP_OWNER
	object_event  6,  6, SPRITE_YOUNGSTER,      STAY, DOWN, TEXT_GOLDENRODBIKESHOP_YOUNGSTER

	def_warps_to GOLDENROD_BIKE_SHOP


	object_const_def
	const_export GOLDENRODFLOWERSHOP_GIRL

GoldenrodFlowerShop_Object:
	db $00 ; border block

	def_warp_events
	warp_event  2,  7, GOLDENROD_CITY, 7
	warp_event  3,  7, GOLDENROD_CITY, 7

	def_bg_events

	def_object_events
	object_event  5,  2, SPRITE_GIRL,           STAY, DOWN, TEXT_GOLDENRODFLOWERSHOP_GIRL

	def_warps_to GOLDENROD_FLOWER_SHOP


	object_const_def
	const_export OLIVINEHOUSE_FISHER

OlivineHouse_Object:
	db $00 ; border block

	def_warp_events
	warp_event  2,  7, OLIVINE_CITY, 4
	warp_event  3,  7, OLIVINE_CITY, 4

	def_bg_events

	def_object_events
	object_event  5,  2, SPRITE_FISHER,         STAY, DOWN, TEXT_OLIVINEHOUSE_FISHER

	def_warps_to OLIVINE_HOUSE


	object_const_def
	const_export CIANWOODHOUSE_GRANNY

CianwoodHouse_Object:
	db $00 ; border block

	def_warp_events
	warp_event  2,  7, CIANWOOD_CITY, 3
	warp_event  3,  7, CIANWOOD_CITY, 3

	def_bg_events

	def_object_events
	object_event  5,  2, SPRITE_GRANNY,         STAY, DOWN, TEXT_CIANWOODHOUSE_GRANNY

	def_warps_to CIANWOOD_HOUSE


	object_const_def
	const_export MAHOGANYHOUSE_MAN

MahoganyHouse_Object:
	db $00 ; border block

	def_warp_events
	warp_event  2,  7, MAHOGANY_TOWN, 4
	warp_event  3,  7, MAHOGANY_TOWN, 4

	def_bg_events

	def_object_events
	object_event  5,  2, SPRITE_MIDDLE_AGED_MAN, STAY, DOWN, TEXT_MAHOGANYHOUSE_MAN

	def_warps_to MAHOGANY_HOUSE


	object_const_def
	const_export MAHOGANYLODGE_GENTLEMAN

MahoganyLodge_Object:
	db $00 ; border block

	def_warp_events
	warp_event  2,  7, MAHOGANY_TOWN, 6
	warp_event  3,  7, MAHOGANY_TOWN, 6

	def_bg_events

	def_object_events
	object_event  6,  2, SPRITE_GENTLEMAN,      STAY, DOWN, TEXT_MAHOGANYLODGE_GENTLEMAN

	def_warps_to MAHOGANY_LODGE


	object_const_def
	const_export MAHOGANYROCKETHOUSE_EXECUTIVE
	const_export MAHOGANYROCKETHOUSE_TERMINAL

MahoganyRocketHouse_Object:
	db $00 ; border block

	def_warp_events
	warp_event  4,  7, MAHOGANY_TOWN, 7
	warp_event  5,  7, MAHOGANY_TOWN, 7

	def_bg_events

	def_object_events
	object_event  6,  2, SPRITE_SCIENTIST,      STAY, DOWN, TEXT_MAHOGANYROCKETHOUSE_EXECUTIVE, OPP_ROCKET, 22
	object_event  2,  5, SPRITE_POKEDEX,        STAY, DOWN, TEXT_MAHOGANYROCKETHOUSE_TERMINAL

	def_warps_to MAHOGANY_ROCKET_HOUSE


	object_const_def
	const_export MAHOGANYSCHOOL_TEACHER
	const_export MAHOGANYSCHOOL_YOUNGSTER

MahoganySchool_Object:
	db $00 ; border block

	def_warp_events
	warp_event  3, 15, MAHOGANY_TOWN, 3
	warp_event  4, 15, MAHOGANY_TOWN, 3

	def_bg_events

	def_object_events
	object_event  2,  3, SPRITE_MIDDLE_AGED_MAN, STAY, DOWN, TEXT_MAHOGANYSCHOOL_TEACHER
	object_event  5,  3, SPRITE_YOUNGSTER,      STAY, DOWN, TEXT_MAHOGANYSCHOOL_YOUNGSTER

	def_warps_to MAHOGANY_SCHOOL


	object_const_def
	const_export BLACKTHORNHOUSE_GRAMPS

BlackthornHouse_Object:
	db $00 ; border block

	def_warp_events
	warp_event  2,  7, BLACKTHORN_CITY, 6
	warp_event  3,  7, BLACKTHORN_CITY, 6

	def_bg_events

	def_object_events
	object_event  5,  2, SPRITE_GRAMPS,         STAY, DOWN, TEXT_BLACKTHORNHOUSE_GRAMPS

	def_warps_to BLACKTHORN_HOUSE


	object_const_def
	const_export ROUTE26HOUSE_COOLTRAINER_M

Route26House_Object:
	db $00 ; border block

	def_warp_events
	warp_event  2,  7, ROUTE_26, 1
	warp_event  3,  7, ROUTE_26, 1

	def_bg_events

	def_object_events
	object_event  5,  2, SPRITE_COOLTRAINER_M,  STAY, DOWN, TEXT_ROUTE26HOUSE_COOLTRAINER_M

	def_warps_to ROUTE_26_HOUSE


	object_const_def
	const_export ROUTE26HOUSE2_LITTLE_GIRL

Route26House2_Object:
	db $00 ; border block

	def_warp_events
	warp_event  2,  7, ROUTE_26, 2
	warp_event  3,  7, ROUTE_26, 2

	def_bg_events

	def_object_events
	object_event  5,  2, SPRITE_LITTLE_GIRL,    STAY, DOWN, TEXT_ROUTE26HOUSE2_LITTLE_GIRL

	def_warps_to ROUTE_26_HOUSE2


	object_const_def
	const_export ROUTE27HOUSE_FISHER

Route27House_Object:
	db $00 ; border block

	def_warp_events
	warp_event  2,  7, ROUTE_27, 1
	warp_event  3,  7, ROUTE_27, 1

	def_bg_events

	def_object_events
	object_event  5,  2, SPRITE_FISHER,         STAY, DOWN, TEXT_ROUTE27HOUSE_FISHER

	def_warps_to ROUTE_27_HOUSE


	object_const_def
	const_export ROUTE30HOUSE_GRANNY

Route30House_Object:
	db $00 ; border block

	def_warp_events
	warp_event  4,  7, ROUTE_30, 1
	warp_event  5,  7, ROUTE_30, 1

	def_bg_events

	def_object_events
	object_event  5,  2, SPRITE_GRANNY,         STAY, DOWN, TEXT_ROUTE30HOUSE_GRANNY

	def_warps_to ROUTE_30_HOUSE


	object_const_def
	const_export ROUTE34DAYCARE_WOMAN

Route34DayCare_Object:
	db $00 ; border block

	def_warp_events
	warp_event  2,  7, ROUTE_34, 1
	warp_event  3,  7, ROUTE_34, 1

	def_bg_events

	def_object_events
	object_event  6,  2, SPRITE_MIDDLE_AGED_WOMAN, STAY, DOWN, TEXT_ROUTE34DAYCARE_WOMAN

	def_warps_to ROUTE_34_DAYCARE


