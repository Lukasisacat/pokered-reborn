	db DEX_AZUMARILL ; pokedex id

	db 100, 50, 80, 50, 65
	;   hp  atk  def  spd  spc

	db WATER, WATER ; type
	db 75 ; catch rate
	db 153 ; base exp

	INCBIN "gfx/pokemon/front/azumarill.pic", 0, 1 ; sprite dimensions
	dw AzumarillPicFront, AzumarillPicBack

	db TACKLE, DEFENSE_CURL, TAIL_WHIP, WATER_GUN ; level 1 learnset
	db GROWTH_FAST ; growth rate

	; tm/hm learnset
	tmhm TOXIC, BLIZZARD, HYPER_BEAM, DOUBLE_TEAM, SWIFT, REST, SURF, STRENGTH
	; end

	db 0 ; padding
