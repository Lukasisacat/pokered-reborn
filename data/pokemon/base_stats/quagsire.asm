	db DEX_QUAGSIRE ; pokedex id

	db 95, 85, 85, 35, 65
	;   hp  atk  def  spd  spc

	db WATER, GROUND ; type
	db 90 ; catch rate
	db 137 ; base exp

	INCBIN "gfx/pokemon/front/quagsire.pic", 0, 1 ; sprite dimensions
	dw QuagsirePicFront, QuagsirePicBack

	db WATER_GUN, TAIL_WHIP, SLAM, AMNESIA ; level 1 learnset
	db GROWTH_MEDIUM_FAST ; growth rate

	; tm/hm learnset
	tmhm TOXIC, HYPER_BEAM, EARTHQUAKE, DIG, DOUBLE_TEAM, REST, SURF, STRENGTH, FLASH
	; end

	db 0 ; padding
