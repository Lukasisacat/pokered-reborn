	db DEX_PINECO ; pokedex id

	db 50, 65, 90, 15, 35
	;   hp  atk  def  spd  spc

	db BUG, BUG ; type
	db 190 ; catch rate
	db 60 ; base exp

	INCBIN "gfx/pokemon/front/pineco.pic", 0, 1 ; sprite dimensions
	dw PinecoPicFront, PinecoPicBack

	db TACKLE, SELFDESTRUCT, TAKE_DOWN, BIDE ; level 1 learnset
	db GROWTH_MEDIUM_FAST ; growth rate

	; tm/hm learnset
	tmhm TOXIC, SOLARBEAM, DOUBLE_TEAM, REST, STRENGTH
	; end

	db 0 ; padding
