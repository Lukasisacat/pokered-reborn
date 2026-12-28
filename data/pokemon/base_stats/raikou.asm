	db DEX_RAIKOU ; pokedex id

	db 90, 85, 75, 115, 107
	;   hp  atk  def  spd  spc

	db ELECTRIC, ELECTRIC ; type
	db 3 ; catch rate
	db 216 ; base exp

	INCBIN "gfx/pokemon/front/raikou.pic", 0, 1 ; sprite dimensions
	dw RaikouPicFront, RaikouPicBack

	db BITE, LEER, THUNDERSHOCK, ROAR ; level 1 learnset
	db GROWTH_SLOW ; growth rate

	; tm/hm learnset
	tmhm TOXIC, HYPER_BEAM, THUNDER, DIG, DOUBLE_TEAM, SWIFT, REST, CUT, STRENGTH, FLASH
	; end

	db 0 ; padding
