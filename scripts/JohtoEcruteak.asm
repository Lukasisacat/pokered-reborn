Route37_Script:
	call EnableAutoTextBoxDrawing
	ld hl, Route37TrainerHeaders
	ld de, Route37_ScriptPointers
	ld a, [wRoute36CurScript]
	call ExecuteCurMapScriptInTable
	ld [wRoute36CurScript], a
	ret

Route37_ScriptPointers:
	def_script_pointers
	dw_const CheckFightingMapTrainers,              SCRIPT_ROUTE37_DEFAULT
	dw_const DisplayEnemyTrainerTextAndStartBattle, SCRIPT_ROUTE37_START_BATTLE
	dw_const EndTrainerBattle,                      SCRIPT_ROUTE37_END_BATTLE

Route37_TextPointers:
	def_text_pointers
	dw_const Route37YoungsterText, TEXT_ROUTE37_YOUNGSTER
	dw_const Route37BugCatcherText, TEXT_ROUTE37_BUG_CATCHER
	dw_const Route37SignText, TEXT_ROUTE37_SIGN

Route37TrainerHeaders:
	def_trainers 1
Route37TrainerHeader0:
	trainer EVENT_BEAT_ROUTE_37_TRAINER_0, 2, Route37YoungsterBattleText, Route37EndBattleText, Route37YoungsterAfterBattleText
Route37TrainerHeader1:
	trainer EVENT_BEAT_ROUTE_37_TRAINER_1, 2, Route37BugCatcherBattleText, Route37EndBattleText, Route37BugCatcherAfterBattleText
	db -1 ; end

Route37YoungsterText:
	text_asm
	ld hl, Route37TrainerHeader0
	call TalkToTrainer
	jp TextScriptEnd

Route37YoungsterBattleText:
	text_far _Route37YoungsterBattleText
	text_end

Route37EndBattleText:
	text_far _Route37EndBattleText
	text_end

Route37YoungsterAfterBattleText:
	text_far _Route37YoungsterAfterBattleText
	text_end

Route37BugCatcherText:
	text_asm
	ld hl, Route37TrainerHeader1
	call TalkToTrainer
	jp TextScriptEnd

Route37BugCatcherBattleText:
	text_far _Route37BugCatcherBattleText
	text_end

Route37BugCatcherAfterBattleText:
	text_far _Route37BugCatcherAfterBattleText
	text_end

Route37SignText:
	text_far _Route37SignText
	text_end


EcruteakCity_Script:
	jp EnableAutoTextBoxDrawing

EcruteakCity_TextPointers:
	def_text_pointers
	dw_const EcruteakCityGramps1Text,        TEXT_ECRUTEAKCITY_GRAMPS1
	dw_const EcruteakCityGramps2Text,        TEXT_ECRUTEAKCITY_GRAMPS2
	dw_const EcruteakCityLassText,           TEXT_ECRUTEAKCITY_LASS
	dw_const EcruteakCityFisherText,         TEXT_ECRUTEAKCITY_FISHER
	dw_const EcruteakCityRocketText,         TEXT_ECRUTEAKCITY_ROCKET
	dw_const EcruteakCitySignText,           TEXT_ECRUTEAKCITY_SIGN
	dw_const EcruteakCityTinTowerSignText,   TEXT_ECRUTEAKCITY_TIN_TOWER_SIGN
	dw_const EcruteakCityDanceSignText,      TEXT_ECRUTEAKCITY_DANCE_THEATER_SIGN
	dw_const EcruteakCityBurnedTowerSignText, TEXT_ECRUTEAKCITY_BURNED_TOWER_SIGN
	dw_const EcruteakCityPokecenterSignText, TEXT_ECRUTEAKCITY_POKECENTER_SIGN
	dw_const EcruteakCityMartSignText,       TEXT_ECRUTEAKCITY_MART_SIGN
	dw_const EcruteakCityGymSignText,        TEXT_ECRUTEAKCITY_GYM_SIGN

EcruteakCityGramps1Text:
	text_far _EcruteakCityGramps1Text
	text_end

EcruteakCityGramps2Text:
	text_far _EcruteakCityGramps2Text
	text_end

EcruteakCityLassText:
	text_far _EcruteakCityLassText
	text_end

EcruteakCityFisherText:
	text_far _EcruteakCityFisherText
	text_end

EcruteakCityRocketText:
	text_asm
	CheckEvent EVENT_BEAT_ECRUTEAK_ROCKET_0
	jr z, .threat
	CheckEvent EVENT_BEAT_ECRUTEAK_ROCKET_1
	jr z, .threat
	ld hl, .LeaveText
	jr .print
.threat
	ld hl, .ThreatText
.print
	call PrintText
	jp TextScriptEnd

.ThreatText:
	text_far _EcruteakCityRocketThreatText
	text_end

.LeaveText:
	text_far _EcruteakCityRocketLeaveText
	text_end

EcruteakCitySignText:
	text_far _EcruteakCitySignText
	text_end

EcruteakCityTinTowerSignText:
	text_far _EcruteakTinTowerSignText
	text_end

EcruteakCityDanceSignText:
	text_far _EcruteakDanceTheaterSignText
	text_end

EcruteakCityBurnedTowerSignText:
	text_far _EcruteakBurnedTowerSignText
	text_end

EcruteakCityPokecenterSignText:
	text_far _EcruteakPokecenterSignText
	text_end

EcruteakCityMartSignText:
	text_far _EcruteakMartSignText
	text_end

EcruteakCityGymSignText:
	text_far _EcruteakGymSignText
	text_end


EcruteakPokecenter1F_Script:
	jp EnableAutoTextBoxDrawing

EcruteakPokecenter1F_TextPointers:
	def_text_pointers
	dw_const EcruteakPokecenterNurseText,       TEXT_ECRUTEAKPOKECENTER_NURSE
	dw_const EcruteakPokecenterPokefanMText,    TEXT_ECRUTEAKPOKECENTER_POKEFAN_M
	dw_const EcruteakPokecenterCooltrainerFText, TEXT_ECRUTEAKPOKECENTER_COOLTRAINER_F

EcruteakPokecenterNurseText:
	script_pokecenter_nurse

EcruteakPokecenterPokefanMText:
	text_far _EcruteakPokecenterPokefanMText
	text_end

EcruteakPokecenterCooltrainerFText:
	text_far _EcruteakPokecenterCooltrainerFText
	text_end


EcruteakMart_Script:
	jp EnableAutoTextBoxDrawing

EcruteakMart_TextPointers:
	def_text_pointers
	dw_const EcruteakMartClerkText,    TEXT_ECRUTEAKMART_CLERK
	dw_const EcruteakMartSuperNerdText, TEXT_ECRUTEAKMART_SUPER_NERD
	dw_const EcruteakMartGrannyText,   TEXT_ECRUTEAKMART_GRANNY

EcruteakMartClerkText::
	script_mart POKE_BALL, SUPER_POTION, REVIVE, ESCAPE_ROPE, SUPER_REPEL, ANTIDOTE, BURN_HEAL, PARLYZ_HEAL

EcruteakMartSuperNerdText:
	text_far _EcruteakMartSuperNerdText
	text_end

EcruteakMartGrannyText:
	text_far _EcruteakMartGrannyText
	text_end


DanceTheater_Script:
	call EnableAutoTextBoxDrawing
	ld hl, DanceTheaterTrainerHeaders
	ld de, DanceTheater_ScriptPointers
	ld a, [wRoute31CurScript]
	call ExecuteCurMapScriptInTable
	ld [wRoute31CurScript], a
	ret

DanceTheater_ScriptPointers:
	def_script_pointers
	dw_const CheckFightingMapTrainers,              SCRIPT_DANCETHEATER_DEFAULT
	dw_const DisplayEnemyTrainerTextAndStartBattle, SCRIPT_DANCETHEATER_START_BATTLE
	dw_const EndTrainerBattle,                      SCRIPT_DANCETHEATER_END_BATTLE

DanceTheater_TextPointers:
	def_text_pointers
	dw_const DanceTheaterKimono1Text, TEXT_DANCETHEATER_KIMONO1
	dw_const DanceTheaterKimono2Text, TEXT_DANCETHEATER_KIMONO2
	dw_const DanceTheaterKimono3Text, TEXT_DANCETHEATER_KIMONO3
	dw_const DanceTheaterRocket1Text, TEXT_DANCETHEATER_ROCKET1
	dw_const DanceTheaterRocket2Text, TEXT_DANCETHEATER_ROCKET2
	dw_const DanceTheaterGrannyText,  TEXT_DANCETHEATER_GRANNY

DanceTheaterTrainerHeaders:
	def_trainers 4
DanceTheaterTrainerHeader0:
	trainer EVENT_BEAT_ECRUTEAK_ROCKET_0, 2, DanceTheaterRocket1BattleText, DanceTheaterEndBattleText, DanceTheaterRocket1AfterBattleText
DanceTheaterTrainerHeader1:
	trainer EVENT_BEAT_ECRUTEAK_ROCKET_1, 2, DanceTheaterRocket2BattleText, DanceTheaterEndBattleText, DanceTheaterRocket2AfterBattleText
	db -1 ; end

DanceTheaterKimono1Text:
	text_far _DanceTheaterKimono1Text
	text_end

DanceTheaterKimono2Text:
	text_far _DanceTheaterKimono2Text
	text_end

DanceTheaterKimono3Text:
	text_far _DanceTheaterKimono3Text
	text_end

DanceTheaterRocket1Text:
	text_asm
	ld hl, DanceTheaterTrainerHeader0
	call TalkToTrainer
	jp TextScriptEnd

DanceTheaterRocket1BattleText:
	text_far _DanceTheaterRocket1BattleText
	text_end

DanceTheaterRocket1AfterBattleText:
	text_far _DanceTheaterRocket1AfterBattleText
	text_end

DanceTheaterRocket2Text:
	text_asm
	ld hl, DanceTheaterTrainerHeader1
	call TalkToTrainer
	jp TextScriptEnd

DanceTheaterRocket2BattleText:
	text_far _DanceTheaterRocket2BattleText
	text_end

DanceTheaterRocket2AfterBattleText:
	text_far _DanceTheaterRocket2AfterBattleText
	text_end

DanceTheaterEndBattleText:
	text_far _DanceTheaterEndBattleText
	text_end

DanceTheaterGrannyText:
	text_asm
	CheckEvent EVENT_ECRUTEAK_ROCKET_REWARD
	jr nz, .after
	CheckEvent EVENT_BEAT_ECRUTEAK_ROCKET_0
	jr z, .not_yet
	CheckEvent EVENT_BEAT_ECRUTEAK_ROCKET_1
	jr z, .not_yet
	ld hl, .ThanksText
	call PrintText
	lb bc, RARE_CANDY, 1
	call GiveItem
	jr nc, .bag_full
	SetEvent EVENT_ECRUTEAK_ROCKET_REWARD
	ld hl, .ReceivedText
	call PrintText
	jr .done
.bag_full
	ld hl, .BagFullText
	call PrintText
	jr .done
.not_yet
	ld hl, .NotYetText
	call PrintText
	jr .done
.after
	CheckEvent EVENT_ILEX_RELAY_SHUTDOWN
	jr z, .after_live
	ld hl, .AfterText
	jr .print_after
.after_live
	ld hl, .AfterLiveText
.print_after
	call PrintText
	jp TextScriptEnd
.done
	jp TextScriptEnd

.NotYetText:
	text_far _DanceTheaterGrannyNotYetText
	text_end

.ThanksText:
	text_far _DanceTheaterGrannyThanksText
	text_end

.ReceivedText:
	text_far _DanceTheaterGrannyReceivedText
	text_end

.BagFullText:
	text_far _DanceTheaterGrannyBagFullText
	text_end

.AfterText:
	text_far _DanceTheaterGrannyAfterText
	text_end

.AfterLiveText:
	text_far _DanceTheaterGrannyAfterLiveText
	text_end


TinTower1F_Script:
	jp EnableAutoTextBoxDrawing

TinTower1F_TextPointers:
	def_text_pointers
	dw_const TinTower1FSageText, TEXT_TINTOWER1F_SAGE

TinTower1FSageText:
	text_asm
	CheckEvent EVENT_ECRUTEAK_ROCKET_REWARD
	jr nz, .final
	CheckEvent EVENT_ILEX_RELAY_SHUTDOWN
	jr nz, .relay
	ld hl, .IntroText
	jr .print
.final
	ld hl, .FinalText
	jr .print
.relay
	ld hl, .RelayText
.print
	call PrintText
	jp TextScriptEnd

.IntroText:
	text_far _TinTower1FSageText
	text_end

.RelayText:
	text_far _TinTower1FSageRelayText
	text_end

.FinalText:
	text_far _TinTower1FSageFinalText
	text_end


TinTower2F_Script:
	jp EnableAutoTextBoxDrawing

TinTower2F_TextPointers:
	def_text_pointers


BurnedTower1F_Script:
	jp EnableAutoTextBoxDrawing

BurnedTower1F_TextPointers:
	def_text_pointers
	dw_const BurnedTower1FFisherText, TEXT_BURNEDTOWER1F_FISHER
	dw_const PickUpItemText,          TEXT_BURNEDTOWER1F_BURN_HEAL
	dw_const PickUpItemText,          TEXT_BURNEDTOWER1F_X_SPEED

BurnedTower1FFisherText:
	text_far _BurnedTower1FFisherText
	text_end


EcruteakGym_Script:
	jp EnableAutoTextBoxDrawing

EcruteakGym_TextPointers:
	def_text_pointers
	dw_const EcruteakGymMortyText,    TEXT_ECRUTEAKGYM_MORTY
	dw_const EcruteakGymTrainer1Text, TEXT_ECRUTEAKGYM_TRAINER1
	dw_const EcruteakGymTrainer2Text, TEXT_ECRUTEAKGYM_TRAINER2
	dw_const EcruteakGymGuideText,    TEXT_ECRUTEAKGYM_GUIDE

EcruteakGymMortyText:
	text_far _EcruteakGymMortyText
	text_end

EcruteakGymTrainer1Text:
	text_far _EcruteakGymTrainer1Text
	text_end

EcruteakGymTrainer2Text:
	text_far _EcruteakGymTrainer2Text
	text_end

EcruteakGymGuideText:
	text_far _EcruteakGymGuideText
	text_end
