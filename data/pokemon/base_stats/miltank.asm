	db DEX_MILTANK ; pokedex id

	db 95, 80, 105, 100, 55
	;   hp  atk  def  spd  spc

	db NORMAL, NORMAL ; type
	db 45 ; catch rate
	db 200 ; base exp

	INCBIN "gfx/pokemon/front/miltank.pic", 0, 1 ; sprite dimensions
	dw MiltankPicFront, MiltankPicBack

	db TACKLE, GROWL, DEFENSE_CURL, STOMP ; level 1 learnset
	db GROWTH_SLOW ; growth rate

	; tm/hm learnset
	tmhm TOXIC, BLIZZARD, HYPER_BEAM, THUNDER, EARTHQUAKE, DOUBLE_TEAM, REST, SURF, STRENGTH
	; end

	db 0 ; padding
