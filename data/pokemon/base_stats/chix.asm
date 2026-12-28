	db DEX_CHIX ; pokedex id

	db 30, 65, 40, 60, 30
	;   hp  atk  def  spd  spc

	db NORMAL, FLYING ; type
	db 190 ; catch rate
	db 56 ; base exp

	INCBIN "gfx/pokemon/front/chix.pic", 0, 1 ; sprite dimensions
	dw ChixPicFront, ChixPicBack

	db PECK, GROWL, QUICK_ATTACK, NO_MOVE ; level 1 learnset
	db GROWTH_MEDIUM_FAST ; growth rate

	; tm/hm learnset
	tmhm TOXIC, BODY_SLAM, TAKE_DOWN, DOUBLE_EDGE, RAGE, MIMIC, DOUBLE_TEAM, BIDE, SWIFT, REST, SUBSTITUTE
	; end

	db 0 ; padding
