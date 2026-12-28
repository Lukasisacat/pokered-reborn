	object_const_def
	const_export SPROUTTOWER1F_ELDER
	const_export SPROUTTOWER1F_MONK
	const_export SPROUTTOWER1F_GRANNY
	const_export SPROUTTOWER1F_TEACHER
	const_export SPROUTTOWER1F_SAGE
	const_export SPROUTTOWER1F_ITEM

SproutTower1F_Object:
	db $1 ; border block

	def_warp_events
	warp_event  9, 15, LAST_MAP, 5
	warp_event 10, 15, LAST_MAP, 5
	warp_event  6,  4, SPROUT_TOWER_2F, 1
	warp_event  2,  6, SPROUT_TOWER_2F, 2
	warp_event 17,  3, SPROUT_TOWER_2F, 3

	def_bg_events

	def_object_events
	object_event  7,  4, SPRITE_GRAMPS, STAY, DOWN, TEXT_SPROUTTOWER1F_ELDER
	object_event  6,  7, SPRITE_GRAMPS, STAY, DOWN, TEXT_SPROUTTOWER1F_MONK
	object_event 11, 12, SPRITE_GRANNY, STAY, LEFT, TEXT_SPROUTTOWER1F_GRANNY
	object_event  9,  9, SPRITE_MIDDLE_AGED_WOMAN, STAY, UP, TEXT_SPROUTTOWER1F_TEACHER
	object_event  2,  1, SPRITE_GRAMPS, STAY, RIGHT, TEXT_SPROUTTOWER1F_SAGE
	object_event 16,  7, SPRITE_POKE_BALL, STAY, DOWN, TEXT_SPROUTTOWER1F_ITEM

	def_warps_to SPROUT_TOWER_1F
