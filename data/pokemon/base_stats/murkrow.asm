	db DEX_MURKROW ; pokedex id

	db 60, 85, 42, 91, 63
	;   hp  atk  def  spd  spc

	db DARK, FLYING ; type
	db 30 ; catch rate
	db 107 ; base exp

	INCBIN "gfx/pokemon/front/murkrow.pic", 0, 1 ; sprite dimensions
	dw MurkrowPicFront, MurkrowPicBack

	db PECK, PURSUIT, HAZE, NIGHT_SHADE ; level 1 learnset
	db GROWTH_MEDIUM_SLOW ; growth rate

	; tm/hm learnset
	tmhm TOXIC, DOUBLE_TEAM, SWIFT, DREAM_EATER, REST, FLY
	; end

	db 0 ; padding
