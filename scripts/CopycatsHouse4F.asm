CopycatsHouse4F_Script:
	jp EnableAutoTextBoxDrawing

CopycatsHouse4F_TextPointers:
	def_text_pointers
	dw_const CopycatsHouse4FNPC, TEXT_COPYCATSHOUSE4F_NPC

CopycatsHouse4FNPC:
	text_far CopycatsHouse4FText
	text_end
