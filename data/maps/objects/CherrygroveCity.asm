CherrygroveCity_Object:
	db $35 ; border block

	def_warp_events
	warp_event 29,  3, CHERRYGROVE_POKECENTER, 1
	warp_event 23,  3, CHERRYGROVE_MART, 1
	warp_event 17,  7, JOHTO_SCHOOL, 1
	warp_event 25,  9, JOHTO_HOUSE_10, 1
	warp_event 31, 11, JOHTO_HOUSE_10, 1

	def_bg_events
	bg_event 30,  8, TEXT_CHERRYGROVE_SIGN
	bg_event 24,  3, TEXT_CHERRYGROVE_MART_SIGN
	bg_event 30,  3, TEXT_CHERRYGROVE_POKECENTER_SIGN

	def_object_events
	object_event 32,  6, SPRITE_GRAMPS, STAY, DOWN, TEXT_CHERRYGROVE_GRAMPS
	object_event 27, 12, SPRITE_GIRL, WALK, LEFT_RIGHT, TEXT_CHERRYGROVE_GIRL
	object_event 23,  7, SPRITE_MIDDLE_AGED_MAN, STAY, RIGHT, TEXT_CHERRYGROVE_MIDDLE_AGED_MAN
	object_event  7, 12, SPRITE_FISHER, STAY, RIGHT, TEXT_CHERRYGROVE_FISHER

	def_warps_to CHERRYGROVE_CITY
