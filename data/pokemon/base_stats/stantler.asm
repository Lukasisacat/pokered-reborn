	db DEX_STANTLER ; pokedex id

	db 73, 95, 62, 85, 75
	;   hp  atk  def  spd  spc

	db NORMAL, NORMAL ; type
	db 45 ; catch rate
	db 165 ; base exp

	INCBIN "gfx/pokemon/front/stantler.pic", 0, 1 ; sprite dimensions
	dw StantlerPicFront, StantlerPicBack

	db TACKLE, LEER, HYPNOSIS, STOMP ; level 1 learnset
	db GROWTH_SLOW ; growth rate

	; tm/hm learnset
	tmhm TOXIC, EARTHQUAKE, PSYCHIC_M, DOUBLE_TEAM, SWIFT, DREAM_EATER, REST, FLASH
	; end

	db 0 ; padding
