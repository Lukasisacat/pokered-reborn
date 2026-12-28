	db DEX_TURBAN ; pokedex id

	db  80,  90, 150,  30,  80
	;   hp  atk  def  spd  spc

	db WATER, POISON ; type
	db 60 ; catch rate
	db 203 ; base exp

	INCBIN "gfx/pokemon/front/turban.pic", 0, 1 ; sprite dimensions
	dw TurbanPicFront, TurbanPicBack

	db TACKLE, POISON_STING, WATER_GUN, WITHDRAW ; level 1 learnset
	db GROWTH_SLOW ; growth rate

	; tm/hm learnset
	tmhm TOXIC, BODY_SLAM, TAKE_DOWN, DOUBLE_EDGE, RAGE, MIMIC, DOUBLE_TEAM, BIDE, SWIFT, REST, SUBSTITUTE
	; end

	db 0 ; padding
