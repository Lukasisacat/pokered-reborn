	db DEX_STEELIX ; pokedex id

	db 75, 85, 200, 30, 60
	;   hp  atk  def  spd  spc

	db STEEL, GROUND ; type
	db 25 ; catch rate
	db 196 ; base exp

	INCBIN "gfx/pokemon/front/steelix.pic", 0, 1 ; sprite dimensions
	dw SteelixPicFront, SteelixPicBack

	db TACKLE, SCREECH, BIND, ROCK_THROW ; level 1 learnset
	db GROWTH_MEDIUM_FAST ; growth rate

	; tm/hm learnset
	tmhm TOXIC, HYPER_BEAM, EARTHQUAKE, DIG, DOUBLE_TEAM, REST, CUT, STRENGTH
	; end

	db 0 ; padding
