GoldHouse_Script:
	jp EnableAutoTextBoxDrawing

GoldHouse_TextPointers:
	def_text_pointers
	dw_const GoldHouseGoldText, TEXT_GOLDHOUSE_GOLD

GoldHouseGoldText:
	text_far _GoldHouseGoldText
	text_end
