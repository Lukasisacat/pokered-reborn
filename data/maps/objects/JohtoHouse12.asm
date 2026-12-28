	object_const_def
	const_export JOHTOHOUSE12_GRAMPS

JohtoHouse12_Object:
	db $00 ; border block

	def_warp_events
	warp_event  2,  7, LAST_MAP, 6
	warp_event  3,  7, LAST_MAP, 6

	def_bg_events

	def_object_events
	object_event  2,  3, SPRITE_GRAMPS, STAY, RIGHT, TEXT_JOHTOHOUSE12_GRAMPS

	def_warps_to JOHTO_HOUSE_12
