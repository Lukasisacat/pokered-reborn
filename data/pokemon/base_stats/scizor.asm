	db DEX_SCIZOR ; pokedex id

	db 70, 130, 100, 65, 67
	;   hp  atk  def  spd  spc

	db BUG, STEEL ; type
	db 25 ; catch rate
	db 200 ; base exp

	INCBIN "gfx/pokemon/front/scizor.pic", 0, 1 ; sprite dimensions
	dw ScizorPicFront, ScizorPicBack

	db QUICK_ATTACK, LEER, FOCUS_ENERGY, PURSUIT ; level 1 learnset
	db GROWTH_MEDIUM_FAST ; growth rate

	; tm/hm learnset
	tmhm TOXIC, HYPER_BEAM, DOUBLE_TEAM, SWIFT, REST, CUT, STRENGTH
	; end

	db 0 ; padding
