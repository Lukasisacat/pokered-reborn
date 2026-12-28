	db DEX_BELMITT ; pokedex id

	db  75,  90,  60,  90,  60
	;   hp  atk  def  spd  spc

	db GRASS, POISON ; type
	db 45 ; catch rate
	db 191 ; base exp

	INCBIN "gfx/pokemon/front/belmitt.pic", 0, 1 ; sprite dimensions
	dw BelmittPicFront, BelmittPicBack

	db VINE_WHIP, GROWTH, POISONPOWDER, SLEEP_POWDER ; level 1 learnset
	db GROWTH_MEDIUM_SLOW ; growth rate

	; tm/hm learnset
	tmhm SWORDS_DANCE, TOXIC, BODY_SLAM, TAKE_DOWN, DOUBLE_EDGE, HYPER_BEAM, RAGE, MEGA_DRAIN, SOLARBEAM, MIMIC, DOUBLE_TEAM, BIDE, REST, SUBSTITUTE, CUT
	; end

	db 0 ; padding
