	db DEX_SHUCKLE ; pokedex id

	db 20, 10, 230, 05, 120
	;   hp  atk  def  spd  spc

	db BUG, ROCK ; type
	db 190 ; catch rate
	db 80 ; base exp

	INCBIN "gfx/pokemon/front/shuckle.pic", 0, 1 ; sprite dimensions
	dw ShucklePicFront, ShucklePicBack

	db CONSTRICT, WITHDRAW, WRAP, BIDE ; level 1 learnset
	db GROWTH_MEDIUM_SLOW ; growth rate

	; tm/hm learnset
	tmhm TOXIC, EARTHQUAKE, DIG, DOUBLE_TEAM, REST, STRENGTH, FLASH
	; end

	db 0 ; padding
