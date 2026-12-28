	db DEX_BLISSEY ; pokedex id

	db 255, 10, 10, 55, 105
	;   hp  atk  def  spd  spc

	db NORMAL, NORMAL ; type
	db 30 ; catch rate
	db 255 ; base exp

	INCBIN "gfx/pokemon/front/blissey.pic", 0, 1 ; sprite dimensions
	dw BlisseyPicFront, BlisseyPicBack

	db POUND, GROWL, TAIL_WHIP, SOFTBOILED ; level 1 learnset
	db GROWTH_FAST ; growth rate

	; tm/hm learnset
	tmhm TOXIC, BLIZZARD, HYPER_BEAM, SOLARBEAM, THUNDER, PSYCHIC_M, DOUBLE_TEAM, FIRE_BLAST, DREAM_EATER, REST, STRENGTH, FLASH
	; end

	db 0 ; padding
