Route26_Object:
	db $05 ; border block

	def_warp_events
	warp_event 15, 57, ROUTE_26_HOUSE, 1
	warp_event  5, 71, ROUTE_26_HOUSE2, 1

	def_bg_events
	bg_event  8,  6, TEXT_ROUTE26_SIGN

	def_object_events
	object_event 11, 16, SPRITE_COOLTRAINER_M, STAY, RIGHT, TEXT_ROUTE26_COOLTRAINER_M, OPP_JR_TRAINER_M, 15
	object_event  9, 10, SPRITE_COOLTRAINER_F, STAY, LEFT, TEXT_ROUTE26_COOLTRAINER_F, OPP_JR_TRAINER_F, 29
	object_event 18,  8, SPRITE_YOUNGSTER, WALK, LEFT_RIGHT, TEXT_ROUTE26_YOUNGSTER
	object_event 18, 12, SPRITE_HIKER, STAY, DOWN, TEXT_ROUTE26_HIKER

	def_warps_to ROUTE_26
