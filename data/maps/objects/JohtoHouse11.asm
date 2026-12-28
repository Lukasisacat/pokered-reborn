	object_const_def
	const_export JOHTOHOUSE11_GIRL

JohtoHouse11_Object:
	db $00 ; border block

	def_warp_events
	warp_event  2,  7, LAST_MAP, 5
	warp_event  3,  7, LAST_MAP, 5

	def_bg_events

	def_object_events
	object_event  3,  5, SPRITE_GIRL, STAY, LEFT, TEXT_JOHTOHOUSE11_GIRL

	def_warps_to JOHTO_HOUSE_11
