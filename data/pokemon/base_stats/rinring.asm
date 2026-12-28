	db DEX_RINRING ; pokedex id

	db  45,  55,  30,  85,  45
	;   hp  atk  def  spd  spc

	db NORMAL, GHOST ; type
	db 255 ; catch rate
	db 69 ; base exp

	INCBIN "gfx/pokemon/front/rinring.pic", 0, 1 ; sprite dimensions
	dw RinringPicFront, RinringPicBack

	db SCRATCH, GROWL, SING, NO_MOVE ; level 1 learnset
	db GROWTH_MEDIUM_FAST ; growth rate

	; tm/hm learnset
	tmhm TOXIC, BODY_SLAM, TAKE_DOWN, DOUBLE_EDGE, RAGE, MIMIC, DOUBLE_TEAM, BIDE, SWIFT, REST, SUBSTITUTE
	; end

	db 0 ; padding
