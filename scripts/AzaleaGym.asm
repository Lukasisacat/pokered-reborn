AzaleaGym_Script:
	jp EnableAutoTextBoxDrawing

AzaleaGym_TextPointers:
	def_text_pointers
	dw_const AzaleaGymBugsyText,        TEXT_AZALEAGYM_BUGSY
	dw_const AzaleaGymBugCatcher1Text,  TEXT_AZALEAGYM_BUG_CATCHER1
	dw_const AzaleaGymBugCatcher2Text,  TEXT_AZALEAGYM_BUG_CATCHER2
	dw_const AzaleaGymBugCatcher3Text,  TEXT_AZALEAGYM_BUG_CATCHER3
	dw_const AzaleaGymTwin1Text,        TEXT_AZALEAGYM_TWIN1
	dw_const AzaleaGymTwin2Text,        TEXT_AZALEAGYM_TWIN2
	dw_const AzaleaGymGuideText,        TEXT_AZALEAGYM_GUIDE

AzaleaGymBugsyText:
	text_far _AzaleaGymBugsyText
	text_end

AzaleaGymBugCatcher1Text:
	text_far _AzaleaGymBugCatcher1Text
	text_end

AzaleaGymBugCatcher2Text:
	text_far _AzaleaGymBugCatcher2Text
	text_end

AzaleaGymBugCatcher3Text:
	text_far _AzaleaGymBugCatcher3Text
	text_end

AzaleaGymTwin1Text:
	text_far _AzaleaGymTwin1Text
	text_end

AzaleaGymTwin2Text:
	text_far _AzaleaGymTwin2Text
	text_end

AzaleaGymGuideText:
	text_far _AzaleaGymGuideText
	text_end
