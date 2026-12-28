	db DEX_NYANYA ; pokedex id

	db  35,  40,  30,  85,  35
	;   hp  atk  def  spd  spc

	db NORMAL, NORMAL ; type
	db 255 ; catch rate
	db 40 ; base exp

	INCBIN "gfx/pokemon/front/nyanya.pic", 0, 1 ; sprite dimensions
	dw NyanyaPicFront, NyanyaPicBack

	db SCRATCH, GROWL, TAIL_WHIP, NO_MOVE ; level 1 learnset
	db GROWTH_MEDIUM_FAST ; growth rate

	; tm/hm learnset
	tmhm TOXIC, BODY_SLAM, TAKE_DOWN, DOUBLE_EDGE, RAGE, MIMIC, DOUBLE_TEAM, BIDE, SWIFT, REST, SUBSTITUTE
	; end

	db 0 ; padding
