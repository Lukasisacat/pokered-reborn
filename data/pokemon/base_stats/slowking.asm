	db DEX_SLOWKING ; pokedex id

	db 95, 75, 80, 30, 105
	;   hp  atk  def  spd  spc

	db WATER, PSYCHIC_TYPE ; type
	db 70 ; catch rate
	db 164 ; base exp

	INCBIN "gfx/pokemon/front/slowking.pic", 0, 1 ; sprite dimensions
	dw SlowkingPicFront, SlowkingPicBack

	db TACKLE, GROWL, WATER_GUN, CONFUSION ; level 1 learnset
	db GROWTH_MEDIUM_FAST ; growth rate

	; tm/hm learnset
	tmhm TOXIC, BLIZZARD, HYPER_BEAM, EARTHQUAKE, DIG, PSYCHIC_M, DOUBLE_TEAM, FIRE_BLAST, SWIFT, DREAM_EATER, REST, SURF, STRENGTH, FLASH
	; end

	db 0 ; padding
