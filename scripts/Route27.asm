Route27_Script:
	call EnableAutoTextBoxDrawing
	ld hl, Route27TrainerHeaders
	ld de, Route27_ScriptPointers
	ld a, [wRoute27CurScript]
	call ExecuteCurMapScriptInTable
	ld [wRoute27CurScript], a
	ret

Route27_ScriptPointers:
	def_script_pointers
	dw_const CheckFightingMapTrainers,              SCRIPT_ROUTE27_DEFAULT
	dw_const DisplayEnemyTrainerTextAndStartBattle, SCRIPT_ROUTE27_START_BATTLE
	dw_const EndTrainerBattle,                      SCRIPT_ROUTE27_END_BATTLE

Route27_TextPointers:
	def_text_pointers
	dw_const Route27CooltrainerMText, TEXT_ROUTE27_COOLTRAINER_M
	dw_const Route27CooltrainerFText, TEXT_ROUTE27_COOLTRAINER_F
	dw_const Route27YoungsterText,    TEXT_ROUTE27_YOUNGSTER
	dw_const Route27SuperNerdText,    TEXT_ROUTE27_SUPER_NERD
	dw_const Route27SignText,         TEXT_ROUTE27_SIGN

Route27TrainerHeaders:
	def_trainers 1
Route27TrainerHeader0:
	trainer EVENT_BEAT_ROUTE_27_TRAINER_0, 3, Route27CooltrainerMBattleText, Route27EndBattleText, Route27CooltrainerMAfterBattleText
Route27TrainerHeader1:
	trainer EVENT_BEAT_ROUTE_27_TRAINER_1, 3, Route27CooltrainerFBattleText, Route27EndBattleText, Route27CooltrainerFAfterBattleText
	db -1 ; end

Route27CooltrainerMText:
	text_asm
	ld hl, Route27TrainerHeader0
	call TalkToTrainer
	jp TextScriptEnd

Route27CooltrainerMBattleText:
	text_far _Route27CooltrainerMBattleText
	text_end

Route27EndBattleText:
	text_far _Route27EndBattleText
	text_end

Route27CooltrainerMAfterBattleText:
	text_far _Route27CooltrainerMAfterBattleText
	text_end

Route27CooltrainerFText:
	text_asm
	ld hl, Route27TrainerHeader1
	call TalkToTrainer
	jp TextScriptEnd

Route27CooltrainerFBattleText:
	text_far _Route27CooltrainerFBattleText
	text_end

Route27CooltrainerFAfterBattleText:
	text_far _Route27CooltrainerFAfterBattleText
	text_end

Route27YoungsterText:
	text_far _Route27YoungsterText
	text_end

Route27SuperNerdText:
	text_far _Route27SuperNerdText
	text_end

Route27SignText:
	text_far _Route27SignText
	text_end
