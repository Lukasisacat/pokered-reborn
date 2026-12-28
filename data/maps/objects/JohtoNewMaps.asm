	object_const_def
	const_export ILEXSHRINEVAULT_KEEPER
	const_export ILEXSHRINEVAULT_SCIENTIST

IlexShrineVault_Object:
	db $00 ; border block

	def_warp_events
	warp_event 10, 14, ILEX_SHRINE, 2

	def_bg_events

	def_object_events
	object_event 11,  3, SPRITE_GRAMPS, STAY, DOWN, TEXT_ILEXSHRINEVAULT_KEEPER
	object_event  8,  6, SPRITE_SCIENTIST, STAY, DOWN, TEXT_ILEXSHRINEVAULT_SCIENTIST

	def_warps_to ILEX_SHRINE_VAULT


	object_const_def
	const_export TINTOWER3F_SAGE1
	const_export TINTOWER3F_SAGE2

TinTower3F_Object:
	db $00 ; border block

	def_warp_events
	warp_event 10, 14, TIN_TOWER_2F, 2
	warp_event 10,  2, TIN_TOWER_4F, 1

	def_bg_events

	def_object_events
	object_event  8,  6, SPRITE_GRAMPS, STAY, DOWN, TEXT_TINTOWER3F_SAGE1
	object_event 11,  6, SPRITE_GRAMPS, STAY, DOWN, TEXT_TINTOWER3F_SAGE2

	def_warps_to TIN_TOWER_3F


	object_const_def
	const_export TINTOWER4F_ELDER
	const_export TINTOWER4F_SAGE

TinTower4F_Object:
	db $00 ; border block

	def_warp_events
	warp_event 10, 14, TIN_TOWER_3F, 2

	def_bg_events
	bg_event 10,  4, TEXT_TINTOWER4F_ALTAR

	def_object_events
	object_event 11,  3, SPRITE_GRAMPS, STAY, DOWN, TEXT_TINTOWER4F_ELDER
	object_event  8,  6, SPRITE_GRAMPS, STAY, DOWN, TEXT_TINTOWER4F_SAGE

	def_warps_to TIN_TOWER_4F
