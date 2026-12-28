	db DEX_GLIGAR ; pokedex id

	db 65, 75, 105, 85, 50
	;   hp  atk  def  spd  spc

	db GROUND, FLYING ; type
	db 60 ; catch rate
	db 108 ; base exp

	INCBIN "gfx/pokemon/front/gligar.pic", 0, 1 ; sprite dimensions
	dw GligarPicFront, GligarPicBack

	db POISON_STING, SAND_ATTACK, HARDEN, QUICK_ATTACK ; level 1 learnset
	db GROWTH_MEDIUM_SLOW ; growth rate

	; tm/hm learnset
	tmhm TOXIC, DOUBLE_TEAM, SWIFT, REST, CUT, STRENGTH
	; end

	db 0 ; padding
