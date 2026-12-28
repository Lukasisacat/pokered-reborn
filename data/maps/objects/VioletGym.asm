	object_const_def
	const_export VIOLETGYM_FALKNER
	const_export VIOLETGYM_TRAINER1
	const_export VIOLETGYM_TRAINER2
	const_export VIOLETGYM_GUIDE

VioletGym_Object:
	db $3 ; border block

	def_warp_events
	warp_event  4, 15, LAST_MAP, 6
	warp_event  5, 15, LAST_MAP, 6

	def_bg_events

	def_object_events
	object_event  5,  1, SPRITE_COOLTRAINER_M, STAY, DOWN, TEXT_VIOLETGYM_FALKNER
	object_event  7,  6, SPRITE_YOUNGSTER, STAY, LEFT, TEXT_VIOLETGYM_TRAINER1
	object_event  2, 10, SPRITE_YOUNGSTER, STAY, RIGHT, TEXT_VIOLETGYM_TRAINER2
	object_event  7, 13, SPRITE_GYM_GUIDE, STAY, DOWN, TEXT_VIOLETGYM_GUIDE

	def_warps_to VIOLET_GYM
