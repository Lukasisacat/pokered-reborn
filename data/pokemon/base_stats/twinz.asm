	db DEX_TWINZ ; pokedex id

	db  60,  80,  65,  85,  80
	;   hp  atk  def  spd  spc

	db NORMAL, PSYCHIC_TYPE ; type
	db 140 ; catch rate
	db 82 ; base exp

	INCBIN "gfx/pokemon/front/twinz.pic", 0, 1 ; sprite dimensions
	dw TwinzPicFront, TwinzPicBack

	db TACKLE, LEER, CONFUSION, NO_MOVE ; level 1 learnset
	db GROWTH_MEDIUM_FAST ; growth rate

	; tm/hm learnset
	tmhm TOXIC, BODY_SLAM, TAKE_DOWN, DOUBLE_EDGE, RAGE, MIMIC, DOUBLE_TEAM, BIDE, SWIFT, REST, SUBSTITUTE
	; end

	db 0 ; padding
