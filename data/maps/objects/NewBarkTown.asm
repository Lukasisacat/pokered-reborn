NewBarkTown_Object:
	db $05 ; border block

	def_warp_events
	warp_event 13,  5, JOHTO_HOUSE1, 1
	warp_event  6,  3, JOHTO_HOUSE_7, 1
	warp_event  3, 11, JOHTO_HOUSE_9, 1
	warp_event 11, 13, JOHTO_HOUSE_10, 1

	def_bg_events
	bg_event  8,  8, TEXT_NEWBARKTOWN_SIGN
	bg_event 11,  5, TEXT_NEWBARKTOWN_LAB_SIGN

	def_object_events
	object_event  6,  8, SPRITE_GIRL, STAY, DOWN, TEXT_NEWBARKTOWN_GIRL
	object_event 12,  9, SPRITE_FISHER, WALK, UP_DOWN, TEXT_NEWBARKTOWN_FISHER
	object_event  9, 12, SPRITE_YOUNGSTER, STAY, LEFT, TEXT_NEWBARKTOWN_YOUNGSTER
	object_event  4, 10, SPRITE_COOLTRAINER_M, STAY, RIGHT, TEXT_NEWBARKTOWN_COOLTRAINER_M

	def_warps_to NEW_BARK_TOWN
