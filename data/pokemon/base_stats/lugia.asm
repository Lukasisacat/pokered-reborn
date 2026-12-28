	db DEX_LUGIA ; pokedex id

	db 106, 90, 130, 110, 122
	;   hp  atk  def  spd  spc

	db PSYCHIC_TYPE, FLYING ; type
	db 3 ; catch rate
	db 220 ; base exp

	INCBIN "gfx/pokemon/front/lugia.pic", 0, 1 ; sprite dimensions
	dw LugiaPicFront, LugiaPicBack

	db TACKLE, GUST, RECOVER, HYDRO_PUMP ; level 1 learnset
	db GROWTH_SLOW ; growth rate

	; tm/hm learnset
	tmhm TOXIC, BLIZZARD, HYPER_BEAM, THUNDER, EARTHQUAKE, PSYCHIC_M, DOUBLE_TEAM, SWIFT, DREAM_EATER, REST, FLY, SURF, STRENGTH
	; end

	db 0 ; padding
