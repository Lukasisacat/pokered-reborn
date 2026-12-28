	db DEX_SNEASEL ; pokedex id

	db 55, 95, 55, 115, 55
	;   hp  atk  def  spd  spc

	db DARK, ICE ; type
	db 60 ; catch rate
	db 132 ; base exp

	INCBIN "gfx/pokemon/front/sneasel.pic", 0, 1 ; sprite dimensions
	dw SneaselPicFront, SneaselPicBack

	db SCRATCH, LEER, QUICK_ATTACK, SCREECH ; level 1 learnset
	db GROWTH_MEDIUM_SLOW ; growth rate

	; tm/hm learnset
	tmhm TOXIC, BLIZZARD, DIG, DOUBLE_TEAM, SWIFT, DREAM_EATER, REST, CUT, SURF, STRENGTH
	; end

	db 0 ; padding
