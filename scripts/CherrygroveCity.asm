CherrygroveCity_Script:
	jp EnableAutoTextBoxDrawing

CherrygroveCity_TextPointers:
	def_text_pointers
	dw_const CherrygroveCityGrampsText,        TEXT_CHERRYGROVE_GRAMPS
	dw_const CherrygroveCityGirlText,          TEXT_CHERRYGROVE_GIRL
	dw_const CherrygroveCityMiddleAgedManText, TEXT_CHERRYGROVE_MIDDLE_AGED_MAN
	dw_const CherrygroveCityFisherText,        TEXT_CHERRYGROVE_FISHER
	dw_const CherrygroveCitySignText,          TEXT_CHERRYGROVE_SIGN
	dw_const CherrygroveCityMartSignText,      TEXT_CHERRYGROVE_MART_SIGN
	dw_const CherrygroveCityPokecenterSignText, TEXT_CHERRYGROVE_POKECENTER_SIGN

CherrygroveCityGrampsText:
	text_far _CherrygroveCityGrampsText
	text_end

CherrygroveCityGirlText:
	text_far _CherrygroveCityGirlText
	text_end

CherrygroveCityMiddleAgedManText:
	text_far _CherrygroveCityMiddleAgedManText
	text_end

CherrygroveCityFisherText:
	text_far _CherrygroveCityFisherText
	text_end

CherrygroveCitySignText:
	text_far _CherrygroveCitySignText
	text_end

CherrygroveCityMartSignText:
	text_far _CherrygroveCityMartSignText
	text_end

CherrygroveCityPokecenterSignText:
	text_far _CherrygroveCityPokecenterSignText
	text_end
