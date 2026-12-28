	db DEX_SKARMORY ; pokedex id

	db 65, 80, 140, 70, 55
	;   hp  atk  def  spd  spc

	db STEEL, FLYING ; type
	db 25 ; catch rate
	db 168 ; base exp

	INCBIN "gfx/pokemon/front/skarmory.pic", 0, 1 ; sprite dimensions
	dw SkarmoryPicFront, SkarmoryPicBack

	db LEER, PECK, SAND_ATTACK, SWIFT ; level 1 learnset
	db GROWTH_SLOW ; growth rate

	; tm/hm learnset
	tmhm TOXIC, DOUBLE_TEAM, SWIFT, REST, CUT, FLY
	; end

	db 0 ; padding
