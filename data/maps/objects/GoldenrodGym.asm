	object_const_def
	const_export GOLDENRODGYM_WHITNEY
	const_export GOLDENRODGYM_LASS1
	const_export GOLDENRODGYM_LASS2
	const_export GOLDENRODGYM_BEAUTY1
	const_export GOLDENRODGYM_BEAUTY2
	const_export GOLDENRODGYM_GUIDE

GoldenrodGym_Object:
	db $3 ; border block

	def_warp_events
	warp_event  2, 17, LAST_MAP, 5
	warp_event  3, 17, LAST_MAP, 5

	def_bg_events

	def_object_events
	object_event  8,  3, SPRITE_GIRL, STAY, DOWN, TEXT_GOLDENRODGYM_WHITNEY
	object_event  9, 13, SPRITE_GIRL, STAY, RIGHT, TEXT_GOLDENRODGYM_LASS1
	object_event  9,  6, SPRITE_GIRL, STAY, LEFT, TEXT_GOLDENRODGYM_LASS2
	object_event  0,  2, SPRITE_BEAUTY, STAY, DOWN, TEXT_GOLDENRODGYM_BEAUTY1
	object_event 19,  5, SPRITE_BEAUTY, STAY, DOWN, TEXT_GOLDENRODGYM_BEAUTY2
	object_event  5, 15, SPRITE_GYM_GUIDE, STAY, DOWN, TEXT_GOLDENRODGYM_GUIDE

	def_warps_to GOLDENROD_GYM
