	db DEX_TYRANITAR ; pokedex id

	db 100, 134, 110, 61, 97
	;   hp  atk  def  spd  spc

	db ROCK, DARK ; type
	db 45 ; catch rate
	db 218 ; base exp

	INCBIN "gfx/pokemon/front/tyranitar.pic", 0, 1 ; sprite dimensions
	dw TyranitarPicFront, TyranitarPicBack

	db BITE, LEER, SCREECH, SCREECH ; level 1 learnset
	db GROWTH_SLOW ; growth rate

	; tm/hm learnset
	tmhm TOXIC, HYPER_BEAM, EARTHQUAKE, DIG, DOUBLE_TEAM, FIRE_BLAST, REST, CUT, SURF, STRENGTH
	; end

	db 0 ; padding
