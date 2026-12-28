	db DEX_JUMPLUFF ; pokedex id

	db 75, 55, 70, 110, 70
	;   hp  atk  def  spd  spc

	db GRASS, FLYING ; type
	db 45 ; catch rate
	db 176 ; base exp

	INCBIN "gfx/pokemon/front/jumpluff.pic", 0, 1 ; sprite dimensions
	dw JumpluffPicFront, JumpluffPicBack

	db SPLASH, TAIL_WHIP, TACKLE, TAIL_WHIP ; level 1 learnset
	db GROWTH_MEDIUM_SLOW ; growth rate

	; tm/hm learnset
	tmhm TOXIC, HYPER_BEAM, SOLARBEAM, DOUBLE_TEAM, REST, FLASH
	; end

	db 0 ; padding
