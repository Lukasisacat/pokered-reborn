	db DEX_HOOTHOOT ; pokedex id

	db 60, 30, 30, 50, 46
	;   hp  atk  def  spd  spc

	db NORMAL, FLYING ; type
	db 255 ; catch rate
	db 58 ; base exp

	INCBIN "gfx/pokemon/front/hoothoot.pic", 0, 1 ; sprite dimensions
	dw HoothootPicFront, HoothootPicBack

	db TACKLE, GROWL, PECK, HYPNOSIS ; level 1 learnset
	db GROWTH_MEDIUM_FAST ; growth rate

	; tm/hm learnset
	tmhm TOXIC, DOUBLE_TEAM, SWIFT, DREAM_EATER, REST, FLY, FLASH
	; end

	db 0 ; padding
