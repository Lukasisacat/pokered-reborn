GoldenrodGym_Script:
	jp EnableAutoTextBoxDrawing

GoldenrodGym_TextPointers:
	def_text_pointers
	dw_const GoldenrodGymWhitneyText, TEXT_GOLDENRODGYM_WHITNEY
	dw_const GoldenrodGymLass1Text,   TEXT_GOLDENRODGYM_LASS1
	dw_const GoldenrodGymLass2Text,   TEXT_GOLDENRODGYM_LASS2
	dw_const GoldenrodGymBeauty1Text, TEXT_GOLDENRODGYM_BEAUTY1
	dw_const GoldenrodGymBeauty2Text, TEXT_GOLDENRODGYM_BEAUTY2
	dw_const GoldenrodGymGuideText,   TEXT_GOLDENRODGYM_GUIDE

GoldenrodGymWhitneyText:
	text_far _GoldenrodGymWhitneyText
	text_end

GoldenrodGymLass1Text:
	text_far _GoldenrodGymWhitneyText
	text_end

GoldenrodGymLass2Text:
	text_far _GoldenrodGymWhitneyText
	text_end

GoldenrodGymBeauty1Text:
	text_far _GoldenrodGymWhitneyText
	text_end

GoldenrodGymBeauty2Text:
	text_far _GoldenrodGymWhitneyText
	text_end

GoldenrodGymGuideText:
	text_far _GoldenrodGymGuideText
	text_end
