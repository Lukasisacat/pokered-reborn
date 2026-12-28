	db DEX_METTO ; pokedex id

	db 106,  48,  78, 104,  78
	;   hp  atk  def  spd  spc

	db ELECTRIC, ROCK ; type
	db 35 ; catch rate
	db 146 ; base exp

	INCBIN "gfx/pokemon/front/metto.pic", 0, 1 ; sprite dimensions
	dw MettoPicFront, MettoPicBack

	db TACKLE, THUNDERSHOCK, LEER, NO_MOVE ; level 1 learnset
	db GROWTH_MEDIUM_FAST ; growth rate

	; tm/hm learnset
	tmhm TOXIC, BODY_SLAM, TAKE_DOWN, DOUBLE_EDGE, RAGE, MIMIC, DOUBLE_TEAM, BIDE, SWIFT, REST, SUBSTITUTE
	; end

	db 0 ; padding
