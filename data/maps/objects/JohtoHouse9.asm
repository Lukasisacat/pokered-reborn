	object_const_def
	const_export JOHTOHOUSE9_DAUGHTER

JohtoHouse9_Object:
	db $00 ; border block

	def_warp_events
	warp_event  2,  7, LAST_MAP, 3
	warp_event  3,  7, LAST_MAP, 3

	def_bg_events

	def_object_events
	object_event  2,  3, SPRITE_COOLTRAINER_F, STAY, RIGHT, TEXT_JOHTOHOUSE9_DAUGHTER

	def_warps_to JOHTO_HOUSE_9
