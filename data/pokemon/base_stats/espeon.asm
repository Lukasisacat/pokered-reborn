	db DEX_ESPEON ; pokedex id

	db 65, 65, 60, 110, 112
	;   hp  atk  def  spd  spc

	db PSYCHIC_TYPE, PSYCHIC_TYPE ; type
	db 45 ; catch rate
	db 197 ; base exp

	INCBIN "gfx/pokemon/front/espeon.pic", 0, 1 ; sprite dimensions
	dw EspeonPicFront, EspeonPicBack

	db TACKLE, TAIL_WHIP, SAND_ATTACK, CONFUSION ; level 1 learnset
	db GROWTH_MEDIUM_FAST ; growth rate

	; tm/hm learnset
	tmhm TOXIC, HYPER_BEAM, PSYCHIC_M, DOUBLE_TEAM, SWIFT, DREAM_EATER, REST, CUT, FLASH
	; end

	db 0 ; padding
