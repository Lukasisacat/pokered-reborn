	db DEX_MADAME ; pokedex id

	db  67,  105,  70,  95,  73
	;   hp  atk  def  spd  spc

	db NORMAL, FLYING ; type
	db 45 ; catch rate
	db 177 ; base exp

	INCBIN "gfx/pokemon/front/madame.pic", 0, 1 ; sprite dimensions
	dw MadamePicFront, MadamePicBack

	db PECK, GROWL, QUICK_ATTACK, LEER ; level 1 learnset
	db GROWTH_MEDIUM_FAST ; growth rate

	; tm/hm learnset
	tmhm TOXIC, BODY_SLAM, TAKE_DOWN, DOUBLE_EDGE, HYPER_BEAM, RAGE, MIMIC, DOUBLE_TEAM, BIDE, SWIFT, SKY_ATTACK, REST, SUBSTITUTE, FLY
	; end

	db 0 ; padding
