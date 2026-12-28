	db DEX_AIPOM ; pokedex id

	db 55, 70, 55, 85, 47
	;   hp  atk  def  spd  spc

	db NORMAL, NORMAL ; type
	db 45 ; catch rate
	db 94 ; base exp

	INCBIN "gfx/pokemon/front/aipom.pic", 0, 1 ; sprite dimensions
	dw AipomPicFront, AipomPicBack

	db SCRATCH, TAIL_WHIP, SAND_ATTACK, FURY_SWIPES ; level 1 learnset
	db GROWTH_FAST ; growth rate

	; tm/hm learnset
	tmhm TOXIC, THUNDER, DOUBLE_TEAM, SWIFT, DREAM_EATER, REST, CUT, STRENGTH
	; end

	db 0 ; padding
