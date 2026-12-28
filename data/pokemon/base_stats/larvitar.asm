	db DEX_LARVITAR ; pokedex id

	db 50, 64, 50, 41, 47
	;   hp  atk  def  spd  spc

	db ROCK, GROUND ; type
	db 45 ; catch rate
	db 67 ; base exp

	INCBIN "gfx/pokemon/front/larvitar.pic", 0, 1 ; sprite dimensions
	dw LarvitarPicFront, LarvitarPicBack

	db BITE, LEER, SCREECH, ROCK_SLIDE ; level 1 learnset
	db GROWTH_SLOW ; growth rate

	; tm/hm learnset
	tmhm TOXIC, HYPER_BEAM, EARTHQUAKE, DIG, DOUBLE_TEAM, REST
	; end

	db 0 ; padding
