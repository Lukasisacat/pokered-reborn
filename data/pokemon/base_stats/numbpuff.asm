	db DEX_NUMBPUFF ; pokedex id

	db  90,  112,  100,  75,  65
	;   hp  atk  def  spd  spc

	db WATER, ELECTRIC ; type
	db 35 ; catch rate
	db 190 ; base exp

	INCBIN "gfx/pokemon/front/numbpuff.pic", 0, 1 ; sprite dimensions
	dw NumbpuffPicFront, NumbpuffPicBack

	db TACKLE, WATER_GUN, THUNDERSHOCK, HARDEN ; level 1 learnset
	db GROWTH_MEDIUM_FAST ; growth rate

	; tm/hm learnset
	tmhm TOXIC, BODY_SLAM, TAKE_DOWN, DOUBLE_EDGE, BUBBLEBEAM, WATER_GUN, ICE_BEAM, BLIZZARD, HYPER_BEAM, RAGE, THUNDERBOLT, THUNDER, THUNDER_WAVE, MIMIC, DOUBLE_TEAM, BIDE, SWIFT, REST, SUBSTITUTE, SURF
	; end

	db 0 ; padding
