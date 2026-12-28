	db DEX_BALLERINE ; pokedex id

	db 20, 25, 45, 60, 80
	;   hp  atk  def  spd  spc

	db PSYCHIC_TYPE, PSYCHIC_TYPE ; type
	db 130 ; catch rate
	db 78 ; base exp

	INCBIN "gfx/pokemon/front/ballerine.pic", 0, 1 ; sprite dimensions
	dw BallerinePicFront, BallerinePicBack

	db POUND, GROWL, CONFUSION, PSYCHIC_M ; level 1 learnset
	db GROWTH_MEDIUM_FAST ; growth rate

	; tm/hm learnset
	tmhm TOXIC, BODY_SLAM, TAKE_DOWN, DOUBLE_EDGE, RAGE, MIMIC, DOUBLE_TEAM, BIDE, SWIFT, REST, SUBSTITUTE
	; end

	db 0 ; padding
