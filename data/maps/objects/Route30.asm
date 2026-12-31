Route30_Object:
	db $05 ; border block

	def_warp_events
	warp_event  7, 39, ROUTE_30_HOUSE, 1
	warp_event 17,  5, JOHTO_HOUSE2, 1

	def_bg_events
	bg_event  9, 43, TEXT_ROUTE30_SIGN
	bg_event  3, 21, TEXT_ROUTE30_TIPS_SIGN

	def_object_events
	object_event  6, 29, SPRITE_YOUNGSTER, STAY, DOWN, TEXT_ROUTE30_YOUNGSTER1
	object_event  5, 23, SPRITE_YOUNGSTER, STAY, LEFT, TEXT_ROUTE30_YOUNGSTER2, OPP_YOUNGSTER, 22
	object_event  7, 31, SPRITE_FISHER, STAY, DOWN, TEXT_ROUTE30_FISHER, OPP_FISHER, 15
	object_event  4,  7, SPRITE_YOUNGSTER, WALK, LEFT_RIGHT, TEXT_ROUTE30_YOUNGSTER3

	def_warps_to ROUTE_30
