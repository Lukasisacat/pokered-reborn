	db DEX_GROTESS ; pokedex id

	db  75,  75,  115,  75,  115
	;   hp  atk  def  spd  spc

	db WATER, ICE ; type
	db 45 ; catch rate
	db 189 ; base exp

	INCBIN "gfx/pokemon/front/grotess.pic", 0, 1 ; sprite dimensions
	dw GrotessPicFront, GrotessPicBack

	db WATER_GUN, BITE, LEER, BUBBLE ; level 1 learnset
	db GROWTH_MEDIUM_FAST ; growth rate

	; tm/hm learnset
	tmhm TOXIC, BODY_SLAM, TAKE_DOWN, DOUBLE_EDGE, BUBBLEBEAM, WATER_GUN, ICE_BEAM, BLIZZARD, HYPER_BEAM, RAGE, MIMIC, DOUBLE_TEAM, BIDE, REST, SUBSTITUTE, SURF, STRENGTH
	; end

	db 0 ; padding
