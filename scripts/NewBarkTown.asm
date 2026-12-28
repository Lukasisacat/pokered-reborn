NewBarkTown_Script:
	jp EnableAutoTextBoxDrawing

NewBarkTown_TextPointers:
	def_text_pointers
	dw_const NewBarkTownGirlText,         TEXT_NEWBARKTOWN_GIRL
	dw_const NewBarkTownFisherText,       TEXT_NEWBARKTOWN_FISHER
	dw_const NewBarkTownYoungsterText,    TEXT_NEWBARKTOWN_YOUNGSTER
	dw_const NewBarkTownCooltrainerMText, TEXT_NEWBARKTOWN_COOLTRAINER_M
	dw_const NewBarkTownSignText,         TEXT_NEWBARKTOWN_SIGN
	dw_const NewBarkTownLabSignText,      TEXT_NEWBARKTOWN_LAB_SIGN

NewBarkTownGirlText:
	text_far _NewBarkTownGirlText
	text_end

NewBarkTownFisherText:
	text_far _NewBarkTownFisherText
	text_end

NewBarkTownYoungsterText:
	text_far _NewBarkTownYoungsterText
	text_end

NewBarkTownCooltrainerMText:
	text_far _NewBarkTownCooltrainerMText
	text_end

NewBarkTownSignText:
	text_far _NewBarkTownSignText
	text_end

NewBarkTownLabSignText:
	text_far _NewBarkTownLabSignText
	text_end
