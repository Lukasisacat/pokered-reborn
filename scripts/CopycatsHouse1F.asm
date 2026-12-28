CopycatsHouse1F_Script:
	jp EnableAutoTextBoxDrawing

CopycatsHouse1F_TextPointers:
	def_text_pointers
	dw_const CopycatsHouse1FMiddleAgedWomanText, TEXT_COPYCATSHOUSE1F_MIDDLE_AGED_WOMAN
	dw_const CopycatsHouse1FMiddleAgedManText,   TEXT_COPYCATSHOUSE1F_MIDDLE_AGED_MAN
	dw_const CopycatsHouse1FChanseyText,         TEXT_COPYCATSHOUSE1F_CHANSEY

CopycatsHouse1FMiddleAgedWomanText:
	text_far _CopycatsHouse1FMiddleAgedWomanText
	text_end

CopycatsHouse1FMiddleAgedManText:
	text_asm
	CheckEvent EVENT_GOT_RADIO_CARD
	jr nz, .already_got
	ld hl, .GiveRadioCardText
	call PrintText
	SetEvent EVENT_GOT_RADIO_CARD
	jr .done
.already_got
	ld hl, .AlreadyGotRadioCardText
	call PrintText
.done
	jp TextScriptEnd

.GiveRadioCardText:
	text_far _SaffronRadioTowerGiveCardText
	sound_get_key_item
	text_far _SaffronRadioTowerCardExplainText
	text_end

.AlreadyGotRadioCardText:
	text_far _CopycatsHouse1FMiddleAgedManText
	text_end

CopycatsHouse1FChanseyText:
	text_far _CopycatsHouse1FChanseyText
	text_end
