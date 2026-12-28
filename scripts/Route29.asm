Route29_Script:
	call EnableAutoTextBoxDrawing
	ld hl, Route29TrainerHeaders
	ld de, Route29_ScriptPointers
	ld a, [wRoute29CurScript]
	call ExecuteCurMapScriptInTable
	ld [wRoute29CurScript], a
	ret

Route29_ScriptPointers:
	def_script_pointers
	dw_const CheckFightingMapTrainers,              SCRIPT_ROUTE29_DEFAULT
	dw_const DisplayEnemyTrainerTextAndStartBattle, SCRIPT_ROUTE29_START_BATTLE
	dw_const EndTrainerBattle,                      SCRIPT_ROUTE29_END_BATTLE

Route29_TextPointers:
	def_text_pointers
	dw_const Route29CooltrainerMText, TEXT_ROUTE29_COOLTRAINER_M
	dw_const Route29YoungsterText,    TEXT_ROUTE29_YOUNGSTER
	dw_const Route29GirlText,         TEXT_ROUTE29_GIRL
	dw_const Route29FisherText,       TEXT_ROUTE29_FISHER
	dw_const Route29JrTrainerMText,   TEXT_ROUTE29_JR_TRAINER_M
	dw_const Route29SignText,         TEXT_ROUTE29_SIGN
	dw_const Route29TipsSignText,     TEXT_ROUTE29_TIPS_SIGN

Route29TrainerHeaders:
	def_trainers 2
Route29TrainerHeader0:
	trainer EVENT_BEAT_ROUTE_29_TRAINER_0, 2, Route29YoungsterBattleText, Route29EndBattleText, Route29YoungsterAfterBattleText
Route29TrainerHeader1:
	trainer EVENT_BEAT_ROUTE_29_TRAINER_1, 2, Route29JrTrainerMBattleText, Route29EndBattleText, Route29JrTrainerMAfterBattleText
	db -1 ; end

Route29CooltrainerMText:
	text_far _Route29CooltrainerMText
	text_end

Route29YoungsterText:
	text_asm
	ld hl, Route29TrainerHeader0
	call TalkToTrainer
	jp TextScriptEnd

Route29YoungsterBattleText:
	text_far _Route29YoungsterBattleText
	text_end

Route29EndBattleText:
	text_far _Route29EndBattleText
	text_end

Route29YoungsterAfterBattleText:
	text_far _Route29YoungsterAfterBattleText
	text_end

Route29GirlText:
	text_far _Route29GirlText
	text_end

Route29FisherText:
	text_far _Route29FisherText
	text_end

Route29JrTrainerMText:
	text_asm
	ld hl, Route29TrainerHeader1
	call TalkToTrainer
	jp TextScriptEnd

Route29JrTrainerMBattleText:
	text_far _Route29JrTrainerMBattleText
	text_end

Route29JrTrainerMAfterBattleText:
	text_far _Route29JrTrainerMAfterBattleText
	text_end

Route29SignText:
	text_far _Route29SignText
	text_end

Route29TipsSignText:
	text_far _Route29TipsSignText
	text_end
