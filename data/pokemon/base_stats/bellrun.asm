	db DEX_BELLRUN ; pokedex id

	db  80,  95,  40, 110,  75
	;   hp  atk  def  spd  spc

	db NORMAL, GHOST ; type
	db 90 ; catch rate
	db 148 ; base exp

	INCBIN "gfx/pokemon/front/bellrun.pic", 0, 1 ; sprite dimensions
	dw BellrunPicFront, BellrunPicBack

	db SCRATCH, GROWL, SING, NO_MOVE ; level 1 learnset
	db GROWTH_MEDIUM_FAST ; growth rate

	; tm/hm learnset
	tmhm TOXIC, BODY_SLAM, TAKE_DOWN, DOUBLE_EDGE, RAGE, MIMIC, DOUBLE_TEAM, BIDE, SWIFT, REST, SUBSTITUTE
	; end

	db 0 ; padding
