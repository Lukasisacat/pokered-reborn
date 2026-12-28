	db DEX_TRITALES ; pokedex id

	db  25,  28,  27,  50,  50
	;   hp  atk  def  spd  spc

	db FIRE, FIRE ; type
	db 190 ; catch rate
	db 52 ; base exp

	INCBIN "gfx/pokemon/front/tritales.pic", 0, 1 ; sprite dimensions
	dw TritalesPicFront, TritalesPicBack

	db SCRATCH, GROWL, EMBER, TAIL_WHIP ; level 1 learnset
	db GROWTH_MEDIUM_FAST ; growth rate

	; tm/hm learnset
	tmhm TOXIC, BODY_SLAM, TAKE_DOWN, DOUBLE_EDGE, RAGE, MIMIC, DOUBLE_TEAM, BIDE, SWIFT, REST, SUBSTITUTE
	; end

	db 0 ; padding
