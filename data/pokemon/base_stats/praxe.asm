	db DEX_PRAXE ; pokedex id

	db 75, 140, 100, 55, 65
	;   hp  atk  def  spd  spc

	db BUG, POISON ; type
	db 45 ; catch rate
	db 200 ; base exp

	INCBIN "gfx/pokemon/front/praxe.pic", 0, 1 ; sprite dimensions
	dw PraxePicFront, PraxePicBack

	db SCRATCH, LEER, FURY_CUTTER, NO_MOVE ; level 1 learnset
	db GROWTH_MEDIUM_FAST ; growth rate

	; tm/hm learnset
	tmhm TOXIC, BODY_SLAM, TAKE_DOWN, DOUBLE_EDGE, RAGE, MIMIC, DOUBLE_TEAM, BIDE, SWIFT, REST, SUBSTITUTE
	; end

	db 0 ; padding
