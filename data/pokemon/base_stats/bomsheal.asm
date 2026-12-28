	db DEX_BOMSHEAL ; pokedex id

	db  65, 102,  67,  67, 112
	;   hp  atk  def  spd  spc

	db FIRE, WATER ; type
	db 75 ; catch rate
	db 175 ; base exp

	INCBIN "gfx/pokemon/front/bomsheal.pic", 0, 1 ; sprite dimensions
	dw BomshealPicFront, BomshealPicBack

	db TACKLE, LEER, EMBER, WATER_GUN ; level 1 learnset
	db GROWTH_MEDIUM_FAST ; growth rate

	; tm/hm learnset
	tmhm TOXIC, BODY_SLAM, TAKE_DOWN, DOUBLE_EDGE, RAGE, MIMIC, DOUBLE_TEAM, BIDE, SWIFT, REST, SUBSTITUTE
	; end

	db 0 ; padding
