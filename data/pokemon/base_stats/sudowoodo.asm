	db DEX_SUDOWOODO ; pokedex id

	db 70, 100, 115, 30, 47
	;   hp  atk  def  spd  spc

	db ROCK, ROCK ; type
	db 65 ; catch rate
	db 135 ; base exp

	INCBIN "gfx/pokemon/front/sudowoodo.pic", 0, 1 ; sprite dimensions
	dw SudowoodoPicFront, SudowoodoPicBack

	db ROCK_THROW, MIMIC, LOW_KICK, ROCK_SLIDE ; level 1 learnset
	db GROWTH_MEDIUM_FAST ; growth rate

	; tm/hm learnset
	tmhm TOXIC, EARTHQUAKE, DIG, DOUBLE_TEAM, REST, STRENGTH
	; end

	db 0 ; padding
