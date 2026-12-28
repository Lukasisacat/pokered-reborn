	object_const_def
	const_export JOHTOHOUSE7_ELM
	const_export JOHTOHOUSE7_AIDE

JohtoHouse7_Object:
	db $00 ; border block

	def_warp_events
	warp_event  4, 11, LAST_MAP, 2
	warp_event  5, 11, LAST_MAP, 2

	def_bg_events

	def_object_events
	object_event  5,  2, SPRITE_SCIENTIST, STAY, DOWN, TEXT_JOHTOHOUSE7_ELM
	object_event  2,  9, SPRITE_SCIENTIST, STAY, DOWN, TEXT_JOHTOHOUSE7_AIDE

	def_warps_to JOHTO_HOUSE_7
