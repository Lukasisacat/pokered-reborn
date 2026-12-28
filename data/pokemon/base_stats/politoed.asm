	db DEX_POLITOED ; pokedex id

	db 90, 75, 75, 70, 95
	;   hp  atk  def  spd  spc

	db WATER, WATER ; type
	db 45 ; catch rate
	db 185 ; base exp

	INCBIN "gfx/pokemon/front/politoed.pic", 0, 1 ; sprite dimensions
	dw PolitoedPicFront, PolitoedPicBack

	db WATER_GUN, HYPNOSIS, DOUBLESLAP, NO_MOVE ; level 1 learnset
	db GROWTH_MEDIUM_SLOW ; growth rate

	; tm/hm learnset
	tmhm TOXIC, BLIZZARD, HYPER_BEAM, EARTHQUAKE, PSYCHIC_M, DOUBLE_TEAM, REST, SURF, STRENGTH
	; end

	db 0 ; padding
