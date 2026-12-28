	db DEX_TANGTRIP ; pokedex id

	db  40,  40,  70,  40,  45
	;   hp  atk  def  spd  spc

	db GRASS, GRASS ; type
	db 140 ; catch rate
	db 85 ; base exp

	INCBIN "gfx/pokemon/front/tangtrip.pic", 0, 1 ; sprite dimensions
	dw TangtripPicFront, TangtripPicBack

	db VINE_WHIP, BIND, GROWTH, WRAP ; level 1 learnset
	db GROWTH_MEDIUM_FAST ; growth rate

	; tm/hm learnset
	tmhm SWORDS_DANCE, TOXIC, BODY_SLAM, TAKE_DOWN, DOUBLE_EDGE, HYPER_BEAM, RAGE, MEGA_DRAIN, SOLARBEAM, MIMIC, DOUBLE_TEAM, BIDE, SKULL_BASH, REST, SUBSTITUTE, CUT
	; end

	db 0 ; padding
