	db DEX_LICKILORD ; pokedex id

	db 110, 85, 95, 50, 88
	;   hp  atk  def  spd  spc

	db NORMAL, NORMAL ; type
	db 45 ; catch rate
	db 193 ; base exp

	INCBIN "gfx/pokemon/front/lickilord.pic", 0, 1 ; sprite dimensions
	dw LickilordPicFront, LickilordPicBack

	db LICK, SUPERSONIC, WRAP, NO_MOVE ; level 1 learnset
	db GROWTH_MEDIUM_FAST ; growth rate

	; tm/hm learnset
	tmhm TOXIC, BODY_SLAM, TAKE_DOWN, DOUBLE_EDGE, RAGE, MIMIC, DOUBLE_TEAM, BIDE, SWIFT, REST, SUBSTITUTE
	; end

	db 0 ; padding
