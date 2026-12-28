	object_const_def
	const_export AZALEAGYM_BUGSY
	const_export AZALEAGYM_BUG_CATCHER1
	const_export AZALEAGYM_BUG_CATCHER2
	const_export AZALEAGYM_BUG_CATCHER3
	const_export AZALEAGYM_TWIN1
	const_export AZALEAGYM_TWIN2
	const_export AZALEAGYM_GUIDE

AzaleaGym_Object:
	db $3 ; border block

	def_warp_events
	warp_event  4, 15, LAST_MAP, 5
	warp_event  5, 15, LAST_MAP, 5

	def_bg_events

	def_object_events
	object_event  5,  7, SPRITE_YOUNGSTER, STAY, DOWN, TEXT_AZALEAGYM_BUGSY
	object_event  5,  3, SPRITE_YOUNGSTER, STAY, DOWN, TEXT_AZALEAGYM_BUG_CATCHER1
	object_event  8,  8, SPRITE_YOUNGSTER, STAY, DOWN, TEXT_AZALEAGYM_BUG_CATCHER2
	object_event  0,  2, SPRITE_YOUNGSTER, STAY, DOWN, TEXT_AZALEAGYM_BUG_CATCHER3
	object_event  4, 10, SPRITE_LITTLE_GIRL, STAY, DOWN, TEXT_AZALEAGYM_TWIN1
	object_event  5, 10, SPRITE_LITTLE_GIRL, STAY, DOWN, TEXT_AZALEAGYM_TWIN2
	object_event  7, 13, SPRITE_GYM_GUIDE, STAY, DOWN, TEXT_AZALEAGYM_GUIDE

	def_warps_to AZALEA_GYM
