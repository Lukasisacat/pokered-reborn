JohtoHouse10_Script:
	jp EnableAutoTextBoxDrawing

JohtoHouse10_TextPointers:
	def_text_pointers
	dw_const JohtoHouse10GrampsText, TEXT_JOHTOHOUSE10_GRAMPS

JohtoHouse10GrampsText:
	text_far _JohtoHouse10NeighborText
	text_end
