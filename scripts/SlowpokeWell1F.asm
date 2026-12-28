SlowpokeWell1F_Script:
	jp EnableAutoTextBoxDrawing

SlowpokeWell1F_TextPointers:
	def_text_pointers
	dw_const SlowpokeWell1FElderText, TEXT_SLOWPOKEWELL1F_ELDER
	dw_const SlowpokeWell1FManText, TEXT_SLOWPOKEWELL1F_MAN

SlowpokeWell1FElderText:
	text_far _SlowpokeWell1FElderText
	text_end

SlowpokeWell1FManText:
	text_far _SlowpokeWell1FManText
	text_end
