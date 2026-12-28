	db DEX_LEDYBA ; pokedex id

	db 40, 20, 30, 55, 60
	;   hp  atk  def  spd  spc

	db BUG, FLYING ; type
	db 255 ; catch rate
	db 54 ; base exp

	INCBIN "gfx/pokemon/front/ledyba.pic", 0, 1 ; sprite dimensions
	dw LedybaPicFront, LedybaPicBack

	db TACKLE, SUPERSONIC, COMET_PUNCH, LIGHT_SCREEN ; level 1 learnset
	db GROWTH_FAST ; growth rate

	; tm/hm learnset
	tmhm TOXIC, SOLARBEAM, DIG, DOUBLE_TEAM, SWIFT, REST, FLASH
	; end

	db 0 ; padding
