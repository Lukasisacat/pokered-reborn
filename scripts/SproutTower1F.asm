SproutTower1F_Script:
	jp EnableAutoTextBoxDrawing

SproutTower1F_TextPointers:
	def_text_pointers
	dw_const SproutTower1FElderText,   TEXT_SPROUTTOWER1F_ELDER
	dw_const SproutTower1FMonkText,    TEXT_SPROUTTOWER1F_MONK
	dw_const SproutTower1FGrannyText,  TEXT_SPROUTTOWER1F_GRANNY
	dw_const SproutTower1FTeacherText, TEXT_SPROUTTOWER1F_TEACHER
	dw_const SproutTower1FSageText,    TEXT_SPROUTTOWER1F_SAGE
	dw_const SproutTower1FItemText,    TEXT_SPROUTTOWER1F_ITEM

SproutTower1FElderText:
	text_far _SproutTower1FElderText
	text_end

SproutTower1FMonkText:
	text_far _SproutTower1FMonkText
	text_end

SproutTower1FGrannyText:
	text_far _SproutTower1FGrannyText
	text_end

SproutTower1FTeacherText:
	text_far _SproutTower1FTeacherText
	text_end

SproutTower1FSageText:
	text_far _SproutTower1FSageText
	text_end

SproutTower1FItemText:
	text_far _SproutTower1FItemText
	text_end
