Route27_Object:
	db $35 ; border block

	def_warp_events
	warp_event 33,  7, ROUTE_27_HOUSE, 1

	def_bg_events
	bg_event 25,  7, TEXT_ROUTE27_SIGN

	def_object_events
	object_event 49,  7, SPRITE_COOLTRAINER_M, STAY, UP, TEXT_ROUTE27_COOLTRAINER_M, OPP_JR_TRAINER_M, 14
	object_event 58,  6, SPRITE_COOLTRAINER_F, STAY, LEFT, TEXT_ROUTE27_COOLTRAINER_F, OPP_JR_TRAINER_F, 28
	object_event 64,  7, SPRITE_YOUNGSTER, STAY, LEFT, TEXT_ROUTE27_YOUNGSTER
	object_event 37,  6, SPRITE_SUPER_NERD, STAY, DOWN, TEXT_ROUTE27_SUPER_NERD

	def_warps_to ROUTE_27
