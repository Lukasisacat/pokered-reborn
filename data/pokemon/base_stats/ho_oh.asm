	db DEX_HO_OH ; pokedex id

	db 106, 130, 90, 90, 132
	;   hp  atk  def  spd  spc

	db FIRE, FLYING ; type
	db 3 ; catch rate
	db 220 ; base exp

	INCBIN "gfx/pokemon/front/ho_oh.pic", 0, 1 ; sprite dimensions
	dw HoOhPicFront, HoOhPicBack

	db TACKLE, GUST, RECOVER, FIRE_BLAST ; level 1 learnset
	db GROWTH_SLOW ; growth rate

	; tm/hm learnset
	tmhm TOXIC, HYPER_BEAM, SOLARBEAM, THUNDER, EARTHQUAKE, PSYCHIC_M, DOUBLE_TEAM, FIRE_BLAST, SWIFT, DREAM_EATER, REST, FLY, STRENGTH, FLASH
	; end

	db 0 ; padding
