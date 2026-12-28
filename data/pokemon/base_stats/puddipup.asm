	db DEX_PUDDIPUP ; pokedex id

	db 50, 65, 40, 50, 55
	;   hp  atk  def  spd  spc

	db FIRE, FIRE ; type
	db 190 ; catch rate
	db 45 ; base exp

	INCBIN "gfx/pokemon/front/puddipup.pic", 0, 1 ; sprite dimensions
	dw PuddipupPicFront, PuddipupPicBack

	db SCRATCH, GROWL, EMBER, NO_MOVE ; level 1 learnset
	db GROWTH_MEDIUM_FAST ; growth rate

	; tm/hm learnset
	tmhm TOXIC, BODY_SLAM, TAKE_DOWN, DOUBLE_EDGE, RAGE, MIMIC, DOUBLE_TEAM, BIDE, SWIFT, REST, SUBSTITUTE
	; end

	db 0 ; padding
