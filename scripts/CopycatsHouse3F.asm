CopycatsHouse3F_Script:
	jp EnableAutoTextBoxDrawing

CopycatsHouse3F_TextPointers:
	def_text_pointers
	dw_const CopycatsHouse3FNPC, TEXT_COPYCATSHOUSE3F_NPC

CopycatsHouse3FNPC:
	text_far CopycatsHouse3FText
	text_end
