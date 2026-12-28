	db DEX_UNOWN ; pokedex id

	db 48, 72, 48, 48, 60
	;   hp  atk  def  spd  spc

	db PSYCHIC_TYPE, PSYCHIC_TYPE ; type
	db 225 ; catch rate
	db 61 ; base exp

	INCBIN "gfx/pokemon/front/unown.pic", 0, 1 ; sprite dimensions
	dw UnownPicFront, UnownPicBack

	db TACKLE, NO_MOVE, NO_MOVE, NO_MOVE ; level 1 learnset
	db GROWTH_MEDIUM_FAST ; growth rate

	; tm/hm learnset
	tmhm
	; end

	db 0 ; padding
