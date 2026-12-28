	db DEX_UMBREON ; pokedex id

	db 95, 65, 110, 65, 95
	;   hp  atk  def  spd  spc

	db DARK, DARK ; type
	db 45 ; catch rate
	db 197 ; base exp

	INCBIN "gfx/pokemon/front/umbreon.pic", 0, 1 ; sprite dimensions
	dw UmbreonPicFront, UmbreonPicBack

	db TACKLE, TAIL_WHIP, SAND_ATTACK, PURSUIT ; level 1 learnset
	db GROWTH_MEDIUM_FAST ; growth rate

	; tm/hm learnset
	tmhm TOXIC, HYPER_BEAM, PSYCHIC_M, DOUBLE_TEAM, SWIFT, DREAM_EATER, REST, CUT, FLASH
	; end

	db 0 ; padding
