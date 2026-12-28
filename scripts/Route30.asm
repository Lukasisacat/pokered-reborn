Route30_Script:
	call EnableAutoTextBoxDrawing
	ld hl, Route30TrainerHeaders
	ld de, Route30_ScriptPointers
	ld a, [wRoute30CurScript]
	call ExecuteCurMapScriptInTable
	ld [wRoute30CurScript], a
	ret

Route30_ScriptPointers:
	def_script_pointers
	dw_const CheckFightingMapTrainers,              SCRIPT_ROUTE30_DEFAULT
	dw_const DisplayEnemyTrainerTextAndStartBattle, SCRIPT_ROUTE30_START_BATTLE
	dw_const EndTrainerBattle,                      SCRIPT_ROUTE30_END_BATTLE

Route30_TextPointers:
	def_text_pointers
	dw_const Route30Youngster1Text, TEXT_ROUTE30_YOUNGSTER1
	dw_const Route30Youngster2Text, TEXT_ROUTE30_YOUNGSTER2
	dw_const Route30Youngster3Text, TEXT_ROUTE30_YOUNGSTER3
	dw_const Route30FisherText,     TEXT_ROUTE30_FISHER
	dw_const Route30SignText,       TEXT_ROUTE30_SIGN
	dw_const Route30TipsSignText,   TEXT_ROUTE30_TIPS_SIGN

Route30TrainerHeaders:
	def_trainers 2
Route30TrainerHeader0:
	trainer EVENT_BEAT_ROUTE_30_TRAINER_0, 2, Route30Youngster2BattleText, Route30EndBattleText, Route30Youngster2AfterBattleText
Route30TrainerHeader1:
	trainer EVENT_BEAT_ROUTE_30_TRAINER_1, 2, Route30FisherBattleText, Route30EndBattleText, Route30FisherAfterBattleText
	db -1 ; end

Route30Youngster1Text:
	text_far _Route30Youngster1Text
	text_end

Route30Youngster2Text:
	text_asm
	ld hl, Route30TrainerHeader0
	call TalkToTrainer
	jp TextScriptEnd

Route30Youngster2BattleText:
	text_far _Route30Youngster2BattleText
	text_end

Route30EndBattleText:
	text_far _Route30EndBattleText
	text_end

Route30Youngster2AfterBattleText:
	text_far _Route30Youngster2AfterBattleText
	text_end

Route30Youngster3Text:
	text_far _Route30Youngster3Text
	text_end

Route30FisherText:
	text_asm
	ld hl, Route30TrainerHeader1
	call TalkToTrainer
	jp TextScriptEnd

Route30FisherBattleText:
	text_far _Route30FisherBattleText
	text_end

Route30FisherAfterBattleText:
	text_far _Route30FisherAfterBattleText
	text_end

Route30SignText:
	text_far _Route30SignText
	text_end

Route30TipsSignText:
	text_far _Route30TipsSignText
	text_end
