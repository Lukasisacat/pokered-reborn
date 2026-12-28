	db DEX_CRUIZE ; pokedex id

	db  55,  48,  57,  35,  62
	;   hp  atk  def  spd  spc

	db WATER, WATER ; type
	db 45 ; catch rate
	db 66 ; base exp

	INCBIN "gfx/pokemon/front/cruize.pic", 0, 1 ; sprite dimensions
	dw CruizePicFront, CruizePicBack

	db TACKLE, LEER, WATER_GUN, TAIL_WHIP ; level 1 learnset
	db GROWTH_MEDIUM_SLOW ; growth rate

	; tm/hm learnset
	tmhm TOXIC, BODY_SLAM, TAKE_DOWN, DOUBLE_EDGE, RAGE, MIMIC, DOUBLE_TEAM, BIDE, SWIFT, REST, SUBSTITUTE
	; end

	db 0 ; padding
