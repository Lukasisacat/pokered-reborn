	db DEX_SWINUB ; pokedex id

	db 50, 50, 40, 50, 30
	;   hp  atk  def  spd  spc

	db ICE, GROUND ; type
	db 225 ; catch rate
	db 78 ; base exp

	INCBIN "gfx/pokemon/front/swinub.pic", 0, 1 ; sprite dimensions
	dw SwinubPicFront, SwinubPicBack

	db TACKLE, TAKE_DOWN, MIST, BLIZZARD ; level 1 learnset
	db GROWTH_SLOW ; growth rate

	; tm/hm learnset
	tmhm TOXIC, BLIZZARD, EARTHQUAKE, DOUBLE_TEAM, REST, STRENGTH
	; end

	db 0 ; padding
