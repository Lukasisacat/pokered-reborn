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
	dw_const IlexForestShiftGirlText,  TEXT_ILEXFOREST_SHIFT_GIRL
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
	text_asm
	CheckEvent EVENT_ILEX_RELAY_SHUTDOWN
	jr nz, .calm
	ld hl, .RelayText
	jr .print
.calm
	ld hl, .CalmText
.print
	call PrintText
	jp TextScriptEnd

.RelayText:
	text_far _IlexForestKeeperText
	text_end

.CalmText:
	text_far _IlexForestKeeperCalmText
	text_end

IlexForestBugCatcherText:
	text_asm
	CheckEvent EVENT_ILEX_RELAY_SHUTDOWN
	jr nz, .calm
	ld hl, .LostText
	jr .print
.calm
	ld hl, .CalmText
.print
	call PrintText
	jp TextScriptEnd

.LostText:
	text_far _IlexForestBugCatcherText
	text_end

.CalmText:
	text_far _IlexForestBugCatcherCalmText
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

IlexForestShiftGirlText:
	text_asm
	CheckEvent EVENT_ILEX_RELAY_SHUTDOWN
	jr nz, .calm
	ld hl, .ShiftText
	jr .print
.calm
	ld hl, .CalmText
.print
	call PrintText
	jp TextScriptEnd

.ShiftText:
	text_far _IlexForestShiftGirlText
	text_end

.CalmText:
	text_far _IlexForestShiftGirlCalmText
	text_end

IlexForestLookoutText:
	text_asm
	CheckEvent EVENT_ILEX_RELAY_SHUTDOWN
	jr nz, .calm
	ld hl, .FieldText
	jr .print
.calm
	ld hl, .CalmText
.print
	call PrintText
	jp TextScriptEnd

.FieldText:
	text_far _IlexForestLookoutText
	text_end

.CalmText:
	text_far _IlexForestLookoutCalmText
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
	dw_const IlexShrineAltarText,     TEXT_ILEXSHRINE_ALTAR

IlexShrineTrainerHeaders:
	def_trainers 1
IlexShrineTrainerHeader0:
	trainer EVENT_BEAT_ILEX_EXECUTIVE, 2, IlexShrineExecutiveBattleText, IlexShrineExecutiveEndBattleText, IlexShrineExecutiveAfterBattleText
	db -1 ; end

IlexShrineSageText:
	text_asm
	CheckEvent EVENT_ILEX_RELAY_SHUTDOWN
	jr z, .not_shutdown
	CheckEvent EVENT_ECRUTEAK_ROCKET_REWARD
	jr z, .relay_shutdown
	ld hl, .FinalText
	jr .print
.relay_shutdown
	ld hl, .RelayText
	jr .print
.not_shutdown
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

.RelayText:
	text_far _IlexShrineSageRelayText
	text_end

.FinalText:
	text_far _IlexShrineSageFinalText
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
	text_asm
	CheckEvent EVENT_ILEX_RELAY_SHUTDOWN
	jr z, .live
	ld hl, .DarkText
	call PrintText
	jp TextScriptEnd
.live
	CheckEvent EVENT_BEAT_ILEX_EXECUTIVE
	jr nz, .can_cut
	ld hl, .LockedText
	call PrintText
	jp TextScriptEnd
.can_cut
	ld hl, .PromptText
	call PrintText
	call YesNoChoice
	ld a, [wCurrentMenuItem]
	and a
	jr nz, .keep
	SetEvent EVENT_ILEX_RELAY_SHUTDOWN
	ld hl, .CutText
	call PrintText
	jp TextScriptEnd
.keep
	ld hl, .KeepText
	call PrintText
	jp TextScriptEnd

.DarkText:
	text_far _IlexShrineTerminalDarkText
	text_end

.LockedText:
	text_far _IlexShrineTerminalLockedText
	text_end

.PromptText:
	text_far _IlexShrineTerminalPromptText
	text_end

.CutText:
	text_far _IlexShrineTerminalCutText
	text_end

.KeepText:
	text_far _IlexShrineTerminalKeepText
	text_end

IlexShrineTechText:
	text_asm
	CheckEvent EVENT_ILEX_RELAY_SHUTDOWN
	jr nz, .calm
	ld hl, .LiveText
	jr .print
.calm
	ld hl, .CalmText
.print
	call PrintText
	jp TextScriptEnd

.LiveText:
	text_far _IlexShrineTechText
	text_end

.CalmText:
	text_far _IlexShrineTechCalmText
	text_end

IlexShrineAltarText:
	text_asm
	CheckEvent EVENT_ILEX_RELAY_SHUTDOWN
	jr nz, .calm
	ld hl, .LiveText
	jr .print
.calm
	ld hl, .CalmText
.print
	call PrintText
	jp TextScriptEnd

.LiveText:
	text_far _IlexShrineAltarText
	text_end

.CalmText:
	text_far _IlexShrineAltarCalmText
	text_end
