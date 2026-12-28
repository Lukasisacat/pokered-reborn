	db DEX_PANGSHI ; pokedex id

	db 75, 100, 90, 48, 72
	;   hp  atk  def  spd  spc

	db GHOST, GHOST ; type
	db 45 ; catch rate
	db 189 ; base exp

	INCBIN "gfx/pokemon/front/pangshi.pic", 0, 1 ; sprite dimensions
	dw PangshiPicFront, PangshiPicBack

	db LICK, CONFUSE_RAY, SHADOW_BALL, NO_MOVE ; level 1 learnset
	db GROWTH_MEDIUM_FAST ; growth rate

	; tm/hm learnset
	tmhm TOXIC, BODY_SLAM, TAKE_DOWN, DOUBLE_EDGE, RAGE, MIMIC, DOUBLE_TEAM, BIDE, SWIFT, REST, SUBSTITUTE
	; end

	db 0 ; padding
