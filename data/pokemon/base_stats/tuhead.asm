	db DEX_TUHEAD ; pokedex id

	db  70,  90,  70,  40,  70
	;   hp  atk  def  spd  spc

	db BUG, POISON ; type
	db 90 ; catch rate
	db 134 ; base exp

	INCBIN "gfx/pokemon/front/tuhead.pic", 0, 1 ; sprite dimensions
	dw TuheadPicFront, TuheadPicBack

	db POISON_STING, STRING_SHOT, LEECH_LIFE, BITE ; level 1 learnset
	db GROWTH_FAST ; growth rate

	; tm/hm learnset
	tmhm SWORDS_DANCE, TOXIC, TAKE_DOWN, DOUBLE_EDGE, HYPER_BEAM, RAGE, MEGA_DRAIN, MIMIC, DOUBLE_TEAM, REFLECT, BIDE, SWIFT, REST, SUBSTITUTE, CUT
	; end

	db 0 ; padding
