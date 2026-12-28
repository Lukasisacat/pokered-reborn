	db DEX_FORRETRESS ; pokedex id

	db 75, 90, 140, 40, 60
	;   hp  atk  def  spd  spc

	db BUG, STEEL ; type
	db 75 ; catch rate
	db 118 ; base exp

	INCBIN "gfx/pokemon/front/forretress.pic", 0, 1 ; sprite dimensions
	dw ForretressPicFront, ForretressPicBack

	db TACKLE, SELFDESTRUCT, SELFDESTRUCT, TAKE_DOWN ; level 1 learnset
	db GROWTH_MEDIUM_FAST ; growth rate

	; tm/hm learnset
	tmhm TOXIC, HYPER_BEAM, SOLARBEAM, DOUBLE_TEAM, REST, STRENGTH
	; end

	db 0 ; padding
