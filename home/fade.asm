; Fade routines live in engine/gfx/palettes.asm (bank 1C).
; These thin wrappers keep the original Home labels and switch banks.
LoadGBPal::
	farjp Fade_LoadGBPal

GBFadeInFromBlack::
	farjp Fade_InFromBlack

GBFadeOutToWhite::
	farjp Fade_OutToWhite

GBFadeOutToBlack::
	farjp Fade_OutToBlack

GBFadeInFromWhite::
	farjp Fade_InFromWhite
