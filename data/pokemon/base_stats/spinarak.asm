	db DEX_SPINARAK ; pokedex id

	db 40, 60, 40, 30, 40
	;   hp  atk  def  spd  spc

	db BUG, POISON ; type
	db 255 ; catch rate
	db 54 ; base exp

	INCBIN "gfx/pokemon/front/spinarak.pic", 0, 1 ; sprite dimensions
	dw SpinarakPicFront, SpinarakPicBack

	db POISON_STING, STRING_SHOT, CONSTRICT, NIGHT_SHADE ; level 1 learnset
	db GROWTH_FAST ; growth rate

	; tm/hm learnset
	tmhm TOXIC, SOLARBEAM, DIG, PSYCHIC_M, DOUBLE_TEAM, REST, FLASH
	; end

	db 0 ; padding
