	db DEX_KOTORA ; pokedex id

	db  80,  55,  50,  40,  60
	;   hp  atk  def  spd  spc

	db ELECTRIC, ELECTRIC ; type
	db 190 ; catch rate
	db 61 ; base exp

	INCBIN "gfx/pokemon/front/kotora.pic", 0, 1 ; sprite dimensions
	dw KotoraPicFront, KotoraPicBack

	db TACKLE, GROWL, THUNDERSHOCK, QUICK_ATTACK ; level 1 learnset
	db GROWTH_MEDIUM_FAST ; growth rate

	; tm/hm learnset
	tmhm TOXIC, BODY_SLAM, TAKE_DOWN, DOUBLE_EDGE, RAGE, MIMIC, DOUBLE_TEAM, BIDE, SWIFT, REST, SUBSTITUTE
	; end

	db 0 ; padding
