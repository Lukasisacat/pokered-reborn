	object_const_def
	const_export COPYCATSHOUSE2F_COPYCAT
	const_export COPYCATSHOUSE2F_DODUO
	const_export COPYCATSHOUSE2F_ROCKER
	const_export COPYCATSHOUSE2F_ROCKET

CopycatsHouse2F_Object:
	db $16 ; border block

	def_warp_events
	warp_event  0,  0, COPYCATS_HOUSE_3F, 1
	warp_event  7,  0, COPYCATS_HOUSE_1F, 3

	def_bg_events

	def_object_events
	object_event  3,  4, SPRITE_ROCKER, STAY, DOWN, TEXT_COPYCATSHOUSE2F_COPYCAT
	object_event  6,  3, SPRITE_SCIENTIST, STAY, LEFT, TEXT_COPYCATSHOUSE2F_DODUO
	object_event  1,  5, SPRITE_ROCKER, WALK, ANY_DIR, TEXT_COPYCATSHOUSE2F_ROCKER
	object_event  5,  2, SPRITE_ROCKET, STAY, DOWN, TEXT_COPYCATSHOUSE2F_ROCKET

	def_warps_to COPYCATS_HOUSE_2F
