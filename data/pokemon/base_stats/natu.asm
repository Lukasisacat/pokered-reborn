	db DEX_NATU ; pokedex id

	db 40, 50, 45, 70, 57
	;   hp  atk  def  spd  spc

	db PSYCHIC_TYPE, FLYING ; type
	db 190 ; catch rate
	db 73 ; base exp

	INCBIN "gfx/pokemon/front/natu.pic", 0, 1 ; sprite dimensions
	dw NatuPicFront, NatuPicBack

	db PECK, LEER, NIGHT_SHADE, TELEPORT ; level 1 learnset
	db GROWTH_MEDIUM_FAST ; growth rate

	; tm/hm learnset
	tmhm TOXIC, SOLARBEAM, PSYCHIC_M, DOUBLE_TEAM, SWIFT, DREAM_EATER, REST, FLASH
	; end

	db 0 ; padding
