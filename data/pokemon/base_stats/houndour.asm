	db DEX_HOUNDOUR ; pokedex id

	db 45, 60, 30, 65, 65
	;   hp  atk  def  spd  spc

	db DARK, FIRE ; type
	db 120 ; catch rate
	db 114 ; base exp

	INCBIN "gfx/pokemon/front/houndour.pic", 0, 1 ; sprite dimensions
	dw HoundourPicFront, HoundourPicBack

	db LEER, EMBER, ROAR, SMOG ; level 1 learnset
	db GROWTH_SLOW ; growth rate

	; tm/hm learnset
	tmhm TOXIC, SOLARBEAM, DOUBLE_TEAM, FIRE_BLAST, SWIFT, DREAM_EATER, REST
	; end

	db 0 ; padding
