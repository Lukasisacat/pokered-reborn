JohtoHouse7_Script:
	jp EnableAutoTextBoxDrawing

JohtoHouse7_TextPointers:
	def_text_pointers
	dw_const JohtoHouse7ElmText,  TEXT_JOHTOHOUSE7_ELM
	dw_const JohtoHouse7AideText, TEXT_JOHTOHOUSE7_AIDE

JohtoHouse7ElmText:
	text_asm
	CheckEvent EVENT_ILEX_RELAY_SHUTDOWN
	jr nz, .shutdown
	ld hl, .IntroText
	jr .print
.shutdown
	ld hl, .ShutdownText
.print
	call PrintText
	jp TextScriptEnd

.IntroText:
	text_far _JohtoHouse7ElmText
	text_end

.ShutdownText:
	text_far _JohtoHouse7ElmShutdownText
	text_end

JohtoHouse7AideText:
	text_far _JohtoHouse7AideText
	text_end
