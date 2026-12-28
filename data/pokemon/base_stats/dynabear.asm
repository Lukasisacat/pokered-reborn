	db DEX_DYNABEAR ; pokedex id

	db  85, 103,  85,  96,  95
	;   hp  atk  def  spd  spc

	db FIRE, FIRE ; type
	db 45 ; catch rate
	db 209 ; base exp

	INCBIN "gfx/pokemon/front/dynabear.pic", 0, 1 ; sprite dimensions
	dw DynabearPicFront, DynabearPicBack

	db SCRATCH, LEER, EMBER, BITE ; level 1 learnset
	db GROWTH_MEDIUM_SLOW ; growth rate

	; tm/hm learnset
	tmhm TOXIC, BODY_SLAM, TAKE_DOWN, DOUBLE_EDGE, RAGE, MIMIC, DOUBLE_TEAM, BIDE, SWIFT, REST, SUBSTITUTE
	; end

	db 0 ; padding
