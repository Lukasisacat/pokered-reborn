	db DEX_GRIMBY ; pokedex id

	db  60,  70,  40,  15,  40
	;   hp  atk  def  spd  spc

	db POISON, POISON ; type
	db 190 ; catch rate
	db 51 ; base exp

	INCBIN "gfx/pokemon/front/grimby.pic", 0, 1 ; sprite dimensions
	dw GrimbyPicFront, GrimbyPicBack

	db POISON_STING, TACKLE, SMOG, NO_MOVE ; level 1 learnset
	db GROWTH_MEDIUM_FAST ; growth rate

	; tm/hm learnset
	tmhm TOXIC, BODY_SLAM, TAKE_DOWN, DOUBLE_EDGE, RAGE, MIMIC, DOUBLE_TEAM, BIDE, SWIFT, REST, SUBSTITUTE
	; end

	db 0 ; padding
