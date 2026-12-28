Route26_Script:
	call EnableAutoTextBoxDrawing
	ld hl, Route26TrainerHeaders
	ld de, Route26_ScriptPointers
	ld a, [wRoute26CurScript]
	call ExecuteCurMapScriptInTable
	ld [wRoute26CurScript], a
	ret

Route26_ScriptPointers:
	def_script_pointers
	dw_const CheckFightingMapTrainers,              SCRIPT_ROUTE26_DEFAULT
	dw_const DisplayEnemyTrainerTextAndStartBattle, SCRIPT_ROUTE26_START_BATTLE
	dw_const EndTrainerBattle,                      SCRIPT_ROUTE26_END_BATTLE

Route26_TextPointers:
	def_text_pointers
	dw_const Route26CooltrainerMText, TEXT_ROUTE26_COOLTRAINER_M
	dw_const Route26CooltrainerFText, TEXT_ROUTE26_COOLTRAINER_F
	dw_const Route26YoungsterText,    TEXT_ROUTE26_YOUNGSTER
	dw_const Route26HikerText,        TEXT_ROUTE26_HIKER
	dw_const Route26SignText,         TEXT_ROUTE26_SIGN

Route26TrainerHeaders:
	def_trainers 0
Route26TrainerHeader0:
	trainer EVENT_BEAT_ROUTE_26_TRAINER_0, 3, Route26CooltrainerMBattleText, Route26EndBattleText, Route26CooltrainerMAfterBattleText
Route26TrainerHeader1:
	trainer EVENT_BEAT_ROUTE_26_TRAINER_1, 3, Route26CooltrainerFBattleText, Route26EndBattleText, Route26CooltrainerFAfterBattleText
	db -1 ; end

Route26CooltrainerMText:
	text_asm
	ld hl, Route26TrainerHeader0
	call TalkToTrainer
	jp TextScriptEnd

Route26CooltrainerMBattleText:
	text_far _Route26CooltrainerMBattleText
	text_end

Route26EndBattleText:
	text_far _Route26EndBattleText
	text_end

Route26CooltrainerMAfterBattleText:
	text_far _Route26CooltrainerMAfterBattleText
	text_end

Route26CooltrainerFText:
	text_asm
	ld hl, Route26TrainerHeader1
	call TalkToTrainer
	jp TextScriptEnd

Route26CooltrainerFBattleText:
	text_far _Route26CooltrainerFBattleText
	text_end

Route26CooltrainerFAfterBattleText:
	text_far _Route26CooltrainerFAfterBattleText
	text_end

Route26YoungsterText:
	text_far _Route26YoungsterText
	text_end

Route26HikerText:
	text_far _Route26HikerText
	text_end

Route26SignText:
	text_far _Route26SignText
	text_end
