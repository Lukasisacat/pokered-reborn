	db DEX_GUPGOLD ; pokedex id

	db  40,  50,  50,  52,  40
	;   hp  atk  def  spd  spc

	db WATER, WATER ; type
	db 225 ; catch rate
	db 47 ; base exp

	INCBIN "gfx/pokemon/front/gupgold.pic", 0, 1 ; sprite dimensions
	dw GupgoldPicFront, GupgoldPicBack

	db TACKLE, WATER_GUN, TAIL_WHIP, NO_MOVE ; level 1 learnset
	db GROWTH_MEDIUM_FAST ; growth rate

	; tm/hm learnset
	tmhm TOXIC, BODY_SLAM, TAKE_DOWN, DOUBLE_EDGE, RAGE, MIMIC, DOUBLE_TEAM, BIDE, SWIFT, REST, SUBSTITUTE
	; end

	db 0 ; padding
