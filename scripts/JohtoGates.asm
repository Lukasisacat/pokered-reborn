Route31VioletGate_Script:
	jp EnableAutoTextBoxDrawing

Route31VioletGate_TextPointers:
	def_text_pointers
	dw_const Route31VioletGateOfficerText,      TEXT_ROUTE31VIOLETGATE_OFFICER
	dw_const Route31VioletGateCooltrainerFText, TEXT_ROUTE31VIOLETGATE_COOLTRAINER_F

Route31VioletGateOfficerText:
	text_asm
	ld hl, .Text
	call PrintText
	jp TextScriptEnd
.Text:
	text "Hi, guy!"
	line "Did you visit"
	cont "SPROUT TOWER?"
	prompt

Route31VioletGateCooltrainerFText:
	text_asm
	ld hl, .Text
	call PrintText
	jp TextScriptEnd
.Text:
	text "I came too far"
	line "out. I'd better"
	cont "phone home!"
	prompt


Route33AzaleaGate_Script:
	jp EnableAutoTextBoxDrawing

Route33AzaleaGate_TextPointers:
	def_text_pointers
	dw_const Route33AzaleaGateOfficerText,   TEXT_ROUTE33AZALEAGATE_OFFICER
	dw_const Route33AzaleaGateBugCatcherText, TEXT_ROUTE33AZALEAGATE_BUG_CATCHER

Route33AzaleaGateOfficerText:
	text_asm
	ld hl, .Text
	call PrintText
	jp TextScriptEnd
.Text:
	text "Welcome to"
	line "AZALEA TOWN!"
	para "SLOWPOKE WELL"
	line "is just ahead."
	prompt

Route33AzaleaGateBugCatcherText:
	text_asm
	ld hl, .Text
	call PrintText
	jp TextScriptEnd
.Text:
	text "I caught a"
	line "CATERPIE here!"
	para "It's my best"
	line "friend now!"
	prompt
