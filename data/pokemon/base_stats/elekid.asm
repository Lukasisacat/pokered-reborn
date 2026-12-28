	db DEX_ELEKID ; pokedex id

	db 45, 63, 37, 95, 60
	;   hp  atk  def  spd  spc

	db ELECTRIC, ELECTRIC ; type
	db 45 ; catch rate
	db 106 ; base exp

	INCBIN "gfx/pokemon/front/elekid.pic", 0, 1 ; sprite dimensions
	dw ElekidPicFront, ElekidPicBack

	db QUICK_ATTACK, LEER, THUNDERPUNCH, LIGHT_SCREEN ; level 1 learnset
	db GROWTH_MEDIUM_FAST ; growth rate

	; tm/hm learnset
	tmhm TOXIC, THUNDER, PSYCHIC_M, DOUBLE_TEAM, SWIFT, REST, FLASH
	; end

	db 0 ; padding
