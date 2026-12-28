JohtoHouse7_Script:
	jp EnableAutoTextBoxDrawing

JohtoHouse7_TextPointers:
	def_text_pointers
	dw_const JohtoHouse7ElmText,  TEXT_JOHTOHOUSE7_ELM
	dw_const JohtoHouse7AideText, TEXT_JOHTOHOUSE7_AIDE

JohtoHouse7ElmText:
	text_far _JohtoHouse7ElmText
	text_end

JohtoHouse7AideText:
	text_far _JohtoHouse7AideText
	text_end
