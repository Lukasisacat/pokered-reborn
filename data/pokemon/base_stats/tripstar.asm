	db DEX_TRIPSTAR ; pokedex id

	db  55,  85,  40,  85,  100
	;   hp  atk  def  spd  spc

	db BUG, FLYING ; type
	db 90 ; catch rate
	db 134 ; base exp

	INCBIN "gfx/pokemon/front/tripstar.pic", 0, 1 ; sprite dimensions
	dw TripstarPicFront, TripstarPicBack

	db TACKLE, STRING_SHOT, LEECH_LIFE, WING_ATTACK ; level 1 learnset
	db GROWTH_FAST ; growth rate

	; tm/hm learnset
	tmhm SWORDS_DANCE, TOXIC, TAKE_DOWN, DOUBLE_EDGE, HYPER_BEAM, RAGE, MEGA_DRAIN, MIMIC, DOUBLE_TEAM, REFLECT, BIDE, SWIFT, SKULL_BASH, REST, SUBSTITUTE, CUT, FLY
	; end

	db 0 ; padding
