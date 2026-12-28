	db DEX_ENTEI ; pokedex id

	db 115, 115, 85, 100, 82
	;   hp  atk  def  spd  spc

	db FIRE, FIRE ; type
	db 3 ; catch rate
	db 217 ; base exp

	INCBIN "gfx/pokemon/front/entei.pic", 0, 1 ; sprite dimensions
	dw EnteiPicFront, EnteiPicBack

	db BITE, LEER, EMBER, ROAR ; level 1 learnset
	db GROWTH_SLOW ; growth rate

	; tm/hm learnset
	tmhm TOXIC, HYPER_BEAM, SOLARBEAM, DIG, DOUBLE_TEAM, FIRE_BLAST, SWIFT, REST, CUT, STRENGTH, FLASH
	; end

	db 0 ; padding
