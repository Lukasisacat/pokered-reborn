	db DEX_MAGBY ; pokedex id

	db 45, 75, 37, 83, 62
	;   hp  atk  def  spd  spc

	db FIRE, FIRE ; type
	db 45 ; catch rate
	db 117 ; base exp

	INCBIN "gfx/pokemon/front/magby.pic", 0, 1 ; sprite dimensions
	dw MagbyPicFront, MagbyPicBack

	db EMBER, LEER, SMOG, FIRE_PUNCH ; level 1 learnset
	db GROWTH_MEDIUM_FAST ; growth rate

	; tm/hm learnset
	tmhm TOXIC, PSYCHIC_M, DOUBLE_TEAM, FIRE_BLAST, REST
	; end

	db 0 ; padding
