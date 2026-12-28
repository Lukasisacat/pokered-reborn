	db DEX_RAYLEEP ; pokedex id

	db 65, 40, 70, 70, 110
	;   hp  atk  def  spd  spc

	db WATER, FLYING ; type
	db 25 ; catch rate
	db 168 ; base exp

	INCBIN "gfx/pokemon/front/rayleep.pic", 0, 1 ; sprite dimensions
	dw RayleepPicFront, RayleepPicBack

	db TACKLE, WATER_GUN, GUST, NO_MOVE ; level 1 learnset
	db GROWTH_MEDIUM_FAST ; growth rate

	; tm/hm learnset
	tmhm TOXIC, BODY_SLAM, TAKE_DOWN, DOUBLE_EDGE, RAGE, MIMIC, DOUBLE_TEAM, BIDE, SWIFT, REST, SUBSTITUTE
	; end

	db 0 ; padding
