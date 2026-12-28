VioletGym_Script:
	jp EnableAutoTextBoxDrawing

VioletGym_TextPointers:
	def_text_pointers
	dw_const VioletGymFalknerText,  TEXT_VIOLETGYM_FALKNER
	dw_const VioletGymTrainer1Text, TEXT_VIOLETGYM_TRAINER1
	dw_const VioletGymTrainer2Text, TEXT_VIOLETGYM_TRAINER2
	dw_const VioletGymGuideText,    TEXT_VIOLETGYM_GUIDE

VioletGymFalknerText:
	text_far _VioletGymFalknerText
	text_end

VioletGymTrainer1Text:
	text_far _VioletGymTrainer1Text
	text_end

VioletGymTrainer2Text:
	text_far _VioletGymTrainer2Text
	text_end

VioletGymGuideText:
	text_far _VioletGymGuideText
	text_end
