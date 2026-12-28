	object_const_def
	const_export JOHTOHOUSE10_GRAMPS

JohtoHouse10_Object:
	db $00 ; border block

	def_warp_events
	warp_event  2,  7, LAST_MAP, 4
	warp_event  3,  7, LAST_MAP, 4

	def_bg_events

	def_object_events
	object_event  2,  3, SPRITE_GRAMPS, STAY, RIGHT, TEXT_JOHTOHOUSE10_GRAMPS

	def_warps_to JOHTO_HOUSE_10
