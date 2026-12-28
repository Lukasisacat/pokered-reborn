	db DEX_TOGEPI ; pokedex id

	db 35, 20, 65, 20, 52
	;   hp  atk  def  spd  spc

	db NORMAL, NORMAL ; type
	db 190 ; catch rate
	db 74 ; base exp

	INCBIN "gfx/pokemon/front/togepi.pic", 0, 1 ; sprite dimensions
	dw TogepiPicFront, TogepiPicBack

	db GROWL, METRONOME, DOUBLE_EDGE, NO_MOVE ; level 1 learnset
	db GROWTH_FAST ; growth rate

	; tm/hm learnset
	tmhm TOXIC, SOLARBEAM, PSYCHIC_M, DOUBLE_TEAM, FIRE_BLAST, SWIFT, DREAM_EATER, REST, FLASH
	; end

	db 0 ; padding
