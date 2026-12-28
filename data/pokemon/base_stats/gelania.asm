	db DEX_GELANIA ; pokedex id

	db  90,  85,  125,  75,  60
	;   hp  atk  def  spd  spc

	db GRASS, GRASS ; type
	db 30 ; catch rate
	db 211 ; base exp

	INCBIN "gfx/pokemon/front/gelania.pic", 0, 1 ; sprite dimensions
	dw GelaniaPicFront, GelaniaPicBack

	db ABSORB, VINE_WHIP, WRAP, GROWTH ; level 1 learnset
	db GROWTH_MEDIUM_FAST ; growth rate

	; tm/hm learnset
	tmhm SWORDS_DANCE, TOXIC, BODY_SLAM, TAKE_DOWN, DOUBLE_EDGE, HYPER_BEAM, RAGE, MEGA_DRAIN, SOLARBEAM, MIMIC, DOUBLE_TEAM, BIDE, REST, SUBSTITUTE, CUT
	; end

	db 0 ; padding
