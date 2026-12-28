	db DEX_WARWOLF ; pokedex id

	db  70,  90,  80, 100,  85
	;   hp  atk  def  spd  spc

	db ICE, ICE ; type
	db 45 ; catch rate
	db 191 ; base exp

	INCBIN "gfx/pokemon/front/warwolf.pic", 0, 1 ; sprite dimensions
	dw WarwolfPicFront, WarwolfPicBack

	db TACKLE, LEER, GROWL, BITE ; level 1 learnset
	db GROWTH_MEDIUM_FAST ; growth rate

	; tm/hm learnset
	tmhm TOXIC, BODY_SLAM, TAKE_DOWN, DOUBLE_EDGE, RAGE, MIMIC, DOUBLE_TEAM, BIDE, SWIFT, REST, SUBSTITUTE
	; end

	db 0 ; padding
