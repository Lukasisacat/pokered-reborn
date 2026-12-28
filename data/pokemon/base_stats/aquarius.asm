	db DEX_AQUARIUS ; pokedex id

	db 100,  80,  90,  65,  95
	;   hp  atk  def  spd  spc

	db WATER, WATER ; type
	db 45 ; catch rate
	db 210 ; base exp

	INCBIN "gfx/pokemon/front/aquarius.pic", 0, 1 ; sprite dimensions
	dw AquariusPicFront, AquariusPicBack

	db TACKLE, LEER, WATER_GUN, BITE ; level 1 learnset
	db GROWTH_MEDIUM_SLOW ; growth rate

	; tm/hm learnset
	tmhm TOXIC, BODY_SLAM, TAKE_DOWN, DOUBLE_EDGE, RAGE, MIMIC, DOUBLE_TEAM, BIDE, SWIFT, REST, SUBSTITUTE
	; end

	db 0 ; padding
