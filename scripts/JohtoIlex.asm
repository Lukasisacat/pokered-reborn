IlexForest_Script:
	call EnableAutoTextBoxDrawing
	ld hl, IlexForestTrainerHeaders
	ld de, IlexForest_ScriptPointers
	ld a, [wIlexForestCurScript]
	call ExecuteCurMapScriptInTable
	ld [wIlexForestCurScript], a
	ret

IlexForest_ScriptPointers:
	def_script_pointers
	dw_const CheckFightingMapTrainers,              SCRIPT_ILEXFOREST_DEFAULT
	dw_const DisplayEnemyTrainerTextAndStartBattle, SCRIPT_ILEXFOREST_START_BATTLE
	dw_const EndTrainerBattle,                      SCRIPT_ILEXFOREST_END_BATTLE

IlexForest_TextPointers:
	def_text_pointers
	dw_const IlexForestKeeperText,     TEXT_ILEXFOREST_KEEPER
	dw_const IlexForestBugCatcherText, TEXT_ILEXFOREST_BUG_CATCHER
	dw_const IlexForestRocketText,     TEXT_ILEXFOREST_ROCKET
	dw_const IlexForestNihonGirlText,  TEXT_ILEXFOREST_NIHON_GIRL
	dw_const PickUpItemText,           TEXT_ILEXFOREST_ITEM1
	dw_const PickUpItemText,           TEXT_ILEXFOREST_ITEM2
	dw_const PickUpItemText,           TEXT_ILEXFOREST_ITEM3
	dw_const IlexForestLookoutText,    TEXT_ILEXFOREST_LOOKOUT
	dw_const IlexForestSign1Text,      TEXT_ILEXFOREST_SIGN1
	dw_const IlexForestSign2Text,      TEXT_ILEXFOREST_SIGN2
	dw_const IlexForestSign3Text,      TEXT_ILEXFOREST_SIGN3
	dw_const IlexForestSign4Text,      TEXT_ILEXFOREST_SIGN4

IlexForestTrainerHeaders:
	def_trainers 1
IlexForestTrainerHeader0:
	trainer EVENT_BEAT_ILEX_ROCKET_0, 2, IlexForestRocketBattleText, IlexForestRocketEndBattleText, IlexForestRocketAfterBattleText
	db -1 ; end

IlexForestKeeperText:
	text_far _IlexForestKeeperText
	text_end

IlexForestBugCatcherText:
	text_far _IlexForestBugCatcherText
	text_end

IlexForestRocketText:
	text_asm
	ld hl, IlexForestTrainerHeader0
	call TalkToTrainer
	jp TextScriptEnd

IlexForestRocketBattleText:
	text_far _IlexForestRocketBattleText
	text_end

IlexForestRocketEndBattleText:
	text_far _IlexForestRocketEndBattleText
	text_end

IlexForestRocketAfterBattleText:
	text_far _IlexForestRocketAfterBattleText
	text_end

IlexForestNihonGirlText:
	text_far _IlexForestNihonGirlText
	text_end

IlexForestLookoutText:
	text_far _IlexForestLookoutText
	text_end

IlexForestSign1Text:
	text_far _IlexForestSign1Text
	text_end

IlexForestSign2Text:
	text_far _IlexForestSign2Text
	text_end

IlexForestSign3Text:
	text_far _IlexForestSign3Text
	text_end

IlexForestSign4Text:
	text_far _IlexForestSign4Text
	text_end


IlexShrine_Script:
	call EnableAutoTextBoxDrawing
	ld hl, IlexShrineTrainerHeaders
	ld de, IlexShrine_ScriptPointers
	ld a, [wIlexShrineCurScript]
	call ExecuteCurMapScriptInTable
	ld [wIlexShrineCurScript], a
	ret

IlexShrine_ScriptPointers:
	def_script_pointers
	dw_const CheckFightingMapTrainers,              SCRIPT_ILEXSHRINE_DEFAULT
	dw_const DisplayEnemyTrainerTextAndStartBattle, SCRIPT_ILEXSHRINE_START_BATTLE
	dw_const EndTrainerBattle,                      SCRIPT_ILEXSHRINE_END_BATTLE

IlexShrine_TextPointers:
	def_text_pointers
	dw_const IlexShrineSageText,      TEXT_ILEXSHRINE_SAGE
	dw_const IlexShrineExecutiveText, TEXT_ILEXSHRINE_EXECUTIVE
	dw_const IlexShrineTerminalText,  TEXT_ILEXSHRINE_TERMINAL
	dw_const IlexShrineTechText,      TEXT_ILEXSHRINE_TECH

IlexShrineTrainerHeaders:
	def_trainers 1
IlexShrineTrainerHeader0:
	trainer EVENT_BEAT_ILEX_EXECUTIVE, 2, IlexShrineExecutiveBattleText, IlexShrineExecutiveEndBattleText, IlexShrineExecutiveAfterBattleText
	db -1 ; end

IlexShrineSageText:
	text_asm
	CheckEvent EVENT_BEAT_ILEX_EXECUTIVE
	jr z, .before
	ld hl, .AfterText
	jr .print
.before
	ld hl, .BeforeText
.print
	call PrintText
	jp TextScriptEnd

.BeforeText:
	text_far _IlexShrineSageBeforeText
	text_end

.AfterText:
	text_far _IlexShrineSageAfterText
	text_end

IlexShrineExecutiveText:
	text_asm
	ld hl, IlexShrineTrainerHeader0
	call TalkToTrainer
	jp TextScriptEnd

IlexShrineExecutiveBattleText:
	text_far _IlexShrineExecutiveBattleText
	text_end

IlexShrineExecutiveEndBattleText:
	text_far _IlexShrineExecutiveEndBattleText
	text_end

IlexShrineExecutiveAfterBattleText:
	text_far _IlexShrineExecutiveAfterBattleText
	text_end

IlexShrineTerminalText:
	text_far _IlexShrineTerminalText
	text_end

IlexShrineTechText:
	text_far _IlexShrineTechText
	text_end
