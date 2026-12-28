	db DEX_PHANPY ; pokedex id

	db 90, 60, 60, 40, 40
	;   hp  atk  def  spd  spc

	db GROUND, GROUND ; type
	db 120 ; catch rate
	db 124 ; base exp

	INCBIN "gfx/pokemon/front/phanpy.pic", 0, 1 ; sprite dimensions
	dw PhanpyPicFront, PhanpyPicBack

	db TACKLE, GROWL, DEFENSE_CURL, TAKE_DOWN ; level 1 learnset
	db GROWTH_MEDIUM_FAST ; growth rate

	; tm/hm learnset
	tmhm TOXIC, EARTHQUAKE, DOUBLE_TEAM, REST, STRENGTH
	; end

	db 0 ; padding
