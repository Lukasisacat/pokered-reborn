	db DEX_ANCHORAGE ; pokedex id

	db  55,  80,  85,  85,  85
	;   hp  atk  def  spd  spc

	db WATER, ICE ; type
	db 75 ; catch rate
	db 148 ; base exp

	INCBIN "gfx/pokemon/front/anchorage.pic", 0, 1 ; sprite dimensions
	dw AnchoragePicFront, AnchoragePicBack

	db TACKLE, WATER_GUN, HARDEN, BITE ; level 1 learnset
	db GROWTH_MEDIUM_FAST ; growth rate

	; tm/hm learnset
	tmhm TOXIC, BODY_SLAM, TAKE_DOWN, DOUBLE_EDGE, BUBBLEBEAM, WATER_GUN, ICE_BEAM, BLIZZARD, HYPER_BEAM, RAGE, MIMIC, DOUBLE_TEAM, BIDE, REST, SUBSTITUTE, SURF, STRENGTH
	; end

	db 0 ; padding
