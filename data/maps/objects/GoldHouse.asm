	object_const_def
	const_export GOLDHOUSE_GOLD

GoldHouse_Object:
	db $00 ; border block

	def_warp_events
	warp_event  2,  7, LAST_MAP, 7
	warp_event  3,  7, LAST_MAP, 7

	def_bg_events

	def_object_events
	object_event  2,  3, SPRITE_RED, STAY, DOWN, TEXT_GOLDHOUSE_GOLD

	def_warps_to GOLD_HOUSE
