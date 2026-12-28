	db DEX_PORYGON2 ; pokedex id

	db 85, 80, 90, 60, 100
	;   hp  atk  def  spd  spc

	db NORMAL, NORMAL ; type
	db 45 ; catch rate
	db 180 ; base exp

	INCBIN "gfx/pokemon/front/porygon2.pic", 0, 1 ; sprite dimensions
	dw Porygon2PicFront, Porygon2PicBack

	db TACKLE, CONVERSION, AGILITY, PSYBEAM ; level 1 learnset
	db GROWTH_MEDIUM_FAST ; growth rate

	; tm/hm learnset
	tmhm TOXIC, BLIZZARD, HYPER_BEAM, THUNDER, PSYCHIC_M, DOUBLE_TEAM, SWIFT, DREAM_EATER, REST, FLASH
	; end

	db 0 ; padding
