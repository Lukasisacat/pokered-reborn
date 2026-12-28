	db DEX_PILOSWINE ; pokedex id

	db 100, 100, 80, 50, 60
	;   hp  atk  def  spd  spc

	db ICE, GROUND ; type
	db 75 ; catch rate
	db 160 ; base exp

	INCBIN "gfx/pokemon/front/piloswine.pic", 0, 1 ; sprite dimensions
	dw PiloswinePicFront, PiloswinePicBack

	db HORN_ATTACK, TAKE_DOWN, FURY_ATTACK, MIST ; level 1 learnset
	db GROWTH_SLOW ; growth rate

	; tm/hm learnset
	tmhm TOXIC, BLIZZARD, HYPER_BEAM, EARTHQUAKE, DOUBLE_TEAM, REST, STRENGTH
	; end

	db 0 ; padding
