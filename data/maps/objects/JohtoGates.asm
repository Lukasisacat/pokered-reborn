Route31VioletGate_Object:
	db $00 ; border block

	def_warp_events
	warp_event  0,  4, VIOLET_CITY, 8
	warp_event  0,  5, VIOLET_CITY, 9
	warp_event  9,  4, ROUTE_31, 1
	warp_event  9,  5, ROUTE_31, 2

	def_bg_events

	def_object_events
	object_event  5,  2, SPRITE_GUARD, STAY, DOWN, TEXT_ROUTE31VIOLETGATE_OFFICER
	object_event  1,  2, SPRITE_COOLTRAINER_F, STAY, DOWN, TEXT_ROUTE31VIOLETGATE_COOLTRAINER_F

	def_warps_to ROUTE_31_VIOLET_GATE


Route33AzaleaGate_Object:
	db $00 ; border block

	def_warp_events
	warp_event  0,  4, AZALEA_TOWN, 7
	warp_event  0,  5, AZALEA_TOWN, 8
	warp_event  9,  4, ROUTE_33, 1
	warp_event  9,  5, ROUTE_33, 2

	def_bg_events

	def_object_events
	object_event  5,  2, SPRITE_GUARD, STAY, DOWN, TEXT_ROUTE33AZALEAGATE_OFFICER
	object_event  1,  2, SPRITE_YOUNGSTER, STAY, DOWN, TEXT_ROUTE33AZALEAGATE_BUG_CATCHER

	def_warps_to ROUTE_33_AZALEA_GATE
