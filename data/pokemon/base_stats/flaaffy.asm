	db DEX_FLAAFFY ; pokedex id

	db 70, 55, 55, 45, 70
	;   hp  atk  def  spd  spc

	db ELECTRIC, ELECTRIC ; type
	db 120 ; catch rate
	db 117 ; base exp

	INCBIN "gfx/pokemon/front/flaaffy.pic", 0, 1 ; sprite dimensions
	dw FlaaffyPicFront, FlaaffyPicBack

	db TACKLE, GROWL, THUNDERSHOCK, THUNDERSHOCK ; level 1 learnset
	db GROWTH_MEDIUM_SLOW ; growth rate

	; tm/hm learnset
	tmhm TOXIC, THUNDER, DOUBLE_TEAM, SWIFT, REST, STRENGTH, FLASH
	; end

	db 0 ; padding
