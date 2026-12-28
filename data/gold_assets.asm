SECTION "Gold Assets", ROMX

GoldTitleLogoBottom::
	INCBIN "gfx/title/gold_logo_bottom.2bpp"

GoldTitleLogoTop::
	INCBIN "gfx/title/gold_logo_top.2bpp"

GoldTitleTrail::
	INCBIN "gfx/title/gold_trail.2bpp"

GoldTitleHoohOAM::
	INCBIN "gfx/title/gold_hooh_oam.2bpp"

GoldTitleTilemap::
	INCBIN "gfx/title/gold_logo.tilemap"

; Four BG palettes for the title screen. Index 0 is Gold palette 0, index 1
; is Gold palette 1, index 2 is Gold palette 4 (lower cloud rows), and
; index 3 is Gold palette 3 (the small logo row).
GoldTitleBGPals:
	RGB 31, 31, 31
	RGB 18, 23, 31
	RGB 15, 20, 31
	RGB 00, 00, 00

	RGB 31, 21, 00
	RGB 12, 14, 12
	RGB 15, 20, 31
	RGB 00, 00, 17

	RGB 31, 31, 31
	RGB 23, 26, 31
	RGB 18, 23, 31
	RGB 00, 00, 00

	RGB 31, 31, 31
	RGB 29, 25, 00
	RGB 15, 20, 31
	RGB 17, 10, 01

GoldTitleOBPals:
	RGB 31, 31, 31
	RGB 31, 31, 00
	RGB 26, 22, 00
	RGB 00, 00, 00

GoldIntroWater1::
	INCBIN "gfx/intro/gold_water1.2bpp"

GoldIntroWater2::
	INCBIN "gfx/intro/gold_water2.2bpp"

GoldIntroWaterTilemap::
	INCBIN "gfx/intro/gold_water.tilemap"

GoldIntroGrass1::
	INCBIN "gfx/intro/gold_grass1.2bpp"

GoldIntroGrassTilemap::
	INCBIN "gfx/intro/gold_grass.tilemap"

GoldIntroLaprasOAM::
	INCBIN "gfx/intro/gold_lapras_oam.2bpp"

GoldIntroCharizardOAM::
	INCBIN "gfx/intro/gold_charizard_oam.2bpp"

GoldIntroWaterBGPals:
	RGB 19, 31, 19
	RGB 18, 23, 31
	RGB 11, 21, 28
	RGB 04, 16, 24

GoldIntroWaterOBPals:
	RGB 29, 29, 29
	RGB 20, 19, 20
	RGB 19, 06, 04
	RGB 03, 04, 06

GoldIntroGrassBGPals:
	RGB 31, 31, 31
	RGB 20, 30, 10
	RGB 08, 20, 06
	RGB 00, 00, 00

GoldIntroGrassOBPals:
	RGB 31, 31, 31
	RGB 31, 20, 00
	RGB 18, 07, 00
	RGB 00, 00, 00

GoldIntroMagikarpOAM::
	INCBIN "gfx/intro/gold_magikarp_oam.2bpp"

GoldIntroShellderOAM::
	INCBIN "gfx/intro/gold_shellder_oam.2bpp"

GoldIntroPikachuOAM::
	INCBIN "gfx/intro/gold_pikachu_oam.2bpp"

GoldIntroJigglypuffOAM::
	INCBIN "gfx/intro/gold_jigglypuff_oam.2bpp"

GoldIntroChikoritaOAM::
	INCBIN "gfx/intro/gold_chikorita_oam.2bpp"

GoldIntroCyndaquilOAM::
	INCBIN "gfx/intro/gold_cyndaquil_oam.2bpp"

GoldIntroTotodileOAM::
	INCBIN "gfx/intro/gold_totodile_oam.2bpp"

GoldIntroPikachuOBPals:
	RGB 31, 31, 31
	RGB 31, 31, 00
	RGB 20, 14, 00
	RGB 00, 00, 00

GoldIntroJigglypuffOBPals:
	RGB 31, 31, 31
	RGB 31, 20, 24
	RGB 20, 08, 12
	RGB 00, 00, 00

GoldIntroChikoritaOBPals:
	RGB 31, 31, 31
	RGB 12, 25, 01
	RGB 05, 14, 00
	RGB 00, 00, 00

GoldIntroCyndaquilOBPals:
	RGB 31, 31, 31
	RGB 31, 20, 00
	RGB 15, 07, 00
	RGB 00, 00, 00

GoldIntroTotodileOBPals:
	RGB 31, 31, 31
	RGB 10, 20, 31
	RGB 04, 10, 20
	RGB 00, 00, 00

; Gold's outdoor, indoor, and cave day palettes, and the day outdoor NPC
; object palette.
GoldDayOutdoorBGPal:
	RGB 22, 31, 10
	RGB 12, 25, 01
	RGB 05, 14, 00
	RGB 07, 07, 07

GoldDayIndoorBGPal:
	RGB 30, 28, 26
	RGB 19, 19, 19
	RGB 13, 13, 13
	RGB 07, 07, 07

GoldDayCaveBGPal:
	RGB 27, 31, 27
	RGB 21, 21, 21
	RGB 13, 13, 13
	RGB 07, 07, 07

GoldDayOBPal:
	RGB 27, 31, 27
	RGB 31, 19, 10
	RGB 31, 07, 01
	RGB 00, 00, 00
