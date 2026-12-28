	db DEX_SLUGMA ; pokedex id

	db 40, 40, 40, 20, 55
	;   hp  atk  def  spd  spc

	db FIRE, FIRE ; type
	db 190 ; catch rate
	db 78 ; base exp

	INCBIN "gfx/pokemon/front/slugma.pic", 0, 1 ; sprite dimensions
	dw SlugmaPicFront, SlugmaPicBack

	db SMOG, EMBER, ROCK_THROW, HARDEN ; level 1 learnset
	db GROWTH_MEDIUM_FAST ; growth rate

	; tm/hm learnset
	tmhm TOXIC, DOUBLE_TEAM, FIRE_BLAST, REST
	; end

	db 0 ; padding
