	db DEX_WOLFAN ; pokedex id

	db  70,  60,  50,  55,  70
	;   hp  atk  def  spd  spc

	db ICE, ICE ; type
	db 170 ; catch rate
	db 75 ; base exp

	INCBIN "gfx/pokemon/front/wolfan.pic", 0, 1 ; sprite dimensions
	dw WolfanPicFront, WolfanPicBack

	db TACKLE, LEER, GROWL, NO_MOVE ; level 1 learnset
	db GROWTH_MEDIUM_FAST ; growth rate

	; tm/hm learnset
	tmhm TOXIC, BODY_SLAM, TAKE_DOWN, DOUBLE_EDGE, RAGE, MIMIC, DOUBLE_TEAM, BIDE, SWIFT, REST, SUBSTITUTE
	; end

	db 0 ; padding
