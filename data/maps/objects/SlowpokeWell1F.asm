	object_const_def
	const_export SLOWPOKEWELL1F_ELDER
	const_export SLOWPOKEWELL1F_MAN

SlowpokeWell1F_Object:
	db $3 ; border block

	def_warp_events
	warp_event 14, 35, LAST_MAP, 6
	warp_event 15, 35, LAST_MAP, 6
	warp_event 17, 11, SLOWPOKE_WELL_B1F, 1

	def_bg_events

	def_object_events
	object_event 20, 33, SPRITE_GRAMPS, STAY, UP, TEXT_SLOWPOKEWELL1F_ELDER
	object_event 16, 33, SPRITE_FISHER, STAY, UP, TEXT_SLOWPOKEWELL1F_MAN

	def_warps_to SLOWPOKE_WELL_1F
