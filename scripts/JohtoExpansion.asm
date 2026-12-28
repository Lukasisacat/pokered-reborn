Route31_Script:
	call EnableAutoTextBoxDrawing
	ld hl, Route31TrainerHeaders
	ld de, Route31_ScriptPointers
	ld a, [wRoute31CurScript]
	call ExecuteCurMapScriptInTable
	ld [wRoute31CurScript], a
	ret

Route31_ScriptPointers:
	def_script_pointers
	dw_const CheckFightingMapTrainers,              SCRIPT_ROUTE31_DEFAULT
	dw_const DisplayEnemyTrainerTextAndStartBattle, SCRIPT_ROUTE31_START_BATTLE
	dw_const EndTrainerBattle,                      SCRIPT_ROUTE31_END_BATTLE

Route31_TextPointers:
	def_text_pointers
	dw_const Route31FisherText,       TEXT_ROUTE31_FISHER
	dw_const Route31YoungsterText,    TEXT_ROUTE31_YOUNGSTER
	dw_const Route31CooltrainerMText, TEXT_ROUTE31_COOLTRAINER_M
	dw_const Route31GirlText,         TEXT_ROUTE31_GIRL
	dw_const Route31SignText,         TEXT_ROUTE31_SIGN
	dw_const Route31DarkCaveSignText, TEXT_ROUTE31_DARK_CAVE_SIGN

Route31TrainerHeaders:
	def_trainers 3
Route31TrainerHeader0:
	trainer EVENT_BEAT_ROUTE_31_TRAINER_0, 2, Route31CooltrainerMBattleText, Route31EndBattleText, Route31CooltrainerMAfterBattleText
Route31TrainerHeader1:
	trainer EVENT_BEAT_ROUTE_31_TRAINER_1, 2, Route31GirlBattleText, Route31EndBattleText, Route31GirlAfterBattleText
	db -1 ; end

Route31FisherText:
	text_far _Route31FisherText
	text_end

Route31YoungsterText:
	text_far _Route31YoungsterText
	text_end

Route31CooltrainerMText:
	text_asm
	ld hl, Route31TrainerHeader0
	call TalkToTrainer
	jp TextScriptEnd

Route31CooltrainerMBattleText:
	text_far _Route31CooltrainerMBattleText
	text_end

Route31EndBattleText:
	text_far _Route31EndBattleText
	text_end

Route31CooltrainerMAfterBattleText:
	text_far _Route31CooltrainerMAfterBattleText
	text_end

Route31GirlText:
	text_asm
	ld hl, Route31TrainerHeader1
	call TalkToTrainer
	jp TextScriptEnd

Route31GirlBattleText:
	text_far _Route31GirlBattleText
	text_end

Route31GirlAfterBattleText:
	text_far _Route31GirlAfterBattleText
	text_end

Route31SignText:
	text_far _Route31SignText
	text_end

Route31DarkCaveSignText:
	text_far _Route31DarkCaveSignText
	text_end


VioletCity_Script:
	jp EnableAutoTextBoxDrawing

VioletCity_TextPointers:
	def_text_pointers
	dw_const VioletCityFisherText,        TEXT_VIOLETCITY_FISHER
	dw_const VioletCityGirlText,          TEXT_VIOLETCITY_GIRL
	dw_const VioletCityMiddleAgedManText, TEXT_VIOLETCITY_MIDDLE_AGED_MAN
	dw_const VioletCityGrampsText,        TEXT_VIOLETCITY_GRAMPS
	dw_const VioletCityLittleBoyText,     TEXT_VIOLETCITY_LITTLE_BOY
	dw_const VioletCitySignText,          TEXT_VIOLETCITY_SIGN
	dw_const VioletCityGymSignText,       TEXT_VIOLETCITY_GYM_SIGN
	dw_const VioletCityTowerSignText,     TEXT_VIOLETCITY_TOWER_SIGN
	dw_const VioletCitySchoolSignText,    TEXT_VIOLETCITY_SCHOOL_SIGN

VioletCityFisherText:
	text_far _VioletCityFisherText
	text_end

VioletCityGirlText:
	text_far _VioletCityGirlText
	text_end

VioletCityMiddleAgedManText:
	text_far _VioletCityMiddleAgedManText
	text_end

VioletCityGrampsText:
	text_far _VioletCityGrampsText
	text_end

VioletCityLittleBoyText:
	text_far _VioletCityLittleBoyText
	text_end

VioletCitySignText:
	text_far _VioletCitySignText
	text_end

VioletCityGymSignText:
	text_far _VioletCityGymSignText
	text_end

VioletCityTowerSignText:
	text_far _VioletCityTowerSignText
	text_end

VioletCitySchoolSignText:
	text_far _VioletCitySchoolSignText
	text_end


Route36_Script:
	call EnableAutoTextBoxDrawing
	ld hl, Route36TrainerHeaders
	ld de, Route36_ScriptPointers
	ld a, [wRoute36CurScript]
	call ExecuteCurMapScriptInTable
	ld [wRoute36CurScript], a
	ret

Route36_ScriptPointers:
	def_script_pointers
	dw_const CheckFightingMapTrainers,              SCRIPT_ROUTE36_DEFAULT
	dw_const DisplayEnemyTrainerTextAndStartBattle, SCRIPT_ROUTE36_START_BATTLE
	dw_const EndTrainerBattle,                      SCRIPT_ROUTE36_END_BATTLE

Route36_TextPointers:
	def_text_pointers
	dw_const Route36YoungsterText,    TEXT_ROUTE36_YOUNGSTER
	dw_const Route36CooltrainerFText, TEXT_ROUTE36_COOLTRAINER_F
	dw_const Route36SuperNerdText,    TEXT_ROUTE36_SUPER_NERD
	dw_const Route36HikerText,        TEXT_ROUTE36_HIKER
	dw_const Route36Tips1SignText,    TEXT_ROUTE36_TIPS1_SIGN
	dw_const Route36SignText,         TEXT_ROUTE36_SIGN
	dw_const Route36Tips2SignText,    TEXT_ROUTE36_TIPS2_SIGN
	dw_const Route36RuinsSignText,    TEXT_ROUTE36_RUINS_SIGN

Route36TrainerHeaders:
	def_trainers 1
Route36TrainerHeader0:
	trainer EVENT_BEAT_ROUTE_36_TRAINER_0, 2, Route36YoungsterBattleText, Route36EndBattleText, Route36YoungsterAfterBattleText
Route36TrainerHeader1:
	trainer EVENT_BEAT_ROUTE_36_TRAINER_1, 2, Route36CooltrainerFBattleText, Route36EndBattleText, Route36CooltrainerFAfterBattleText
	db -1 ; end

Route36YoungsterText:
	text_asm
	ld hl, Route36TrainerHeader0
	call TalkToTrainer
	jp TextScriptEnd

Route36YoungsterBattleText:
	text_far _Route36YoungsterBattleText
	text_end

Route36EndBattleText:
	text_far _Route36EndBattleText
	text_end

Route36YoungsterAfterBattleText:
	text_far _Route36YoungsterAfterBattleText
	text_end

Route36CooltrainerFText:
	text_asm
	ld hl, Route36TrainerHeader1
	call TalkToTrainer
	jp TextScriptEnd

Route36CooltrainerFBattleText:
	text_far _Route36CooltrainerFBattleText
	text_end

Route36CooltrainerFAfterBattleText:
	text_far _Route36CooltrainerFAfterBattleText
	text_end

Route36SuperNerdText:
	text_far _Route36SuperNerdText
	text_end

Route36HikerText:
	text_far _Route36HikerText
	text_end

Route36Tips1SignText:
	text_far _Route36Tips1SignText
	text_end

Route36SignText:
	text_far _Route36SignText
	text_end

Route36Tips2SignText:
	text_far _Route36Tips2SignText
	text_end

Route36RuinsSignText:
	text_far _Route36RuinsSignText
	text_end


Route32_Script:
	call EnableAutoTextBoxDrawing
	ld hl, Route32TrainerHeaders
	ld de, Route32_ScriptPointers
	ld a, [wRoute32CurScript]
	call ExecuteCurMapScriptInTable
	ld [wRoute32CurScript], a
	ret

Route32_ScriptPointers:
	def_script_pointers
	dw_const CheckFightingMapTrainers,              SCRIPT_ROUTE32_DEFAULT
	dw_const DisplayEnemyTrainerTextAndStartBattle, SCRIPT_ROUTE32_START_BATTLE
	dw_const EndTrainerBattle,                      SCRIPT_ROUTE32_END_BATTLE

Route32_TextPointers:
	def_text_pointers
	dw_const Route32FisherText,       TEXT_ROUTE32_FISHER
	dw_const Route32YoungsterText,    TEXT_ROUTE32_YOUNGSTER
	dw_const Route32CooltrainerMText, TEXT_ROUTE32_COOLTRAINER_M
	dw_const Route32GirlText,         TEXT_ROUTE32_GIRL
	dw_const Route32SignText,         TEXT_ROUTE32_SIGN
	dw_const Route32RuinsSignText,    TEXT_ROUTE32_RUINS_SIGN
	dw_const Route32UnionSignText,    TEXT_ROUTE32_UNION_SIGN
	dw_const Route32PokecenterSignText, TEXT_ROUTE32_POKECENTER_SIGN

Route32TrainerHeaders:
	def_trainers 1
Route32TrainerHeader0:
	trainer EVENT_BEAT_ROUTE_32_TRAINER_0, 2, Route32FisherBattleText, Route32EndBattleText, Route32FisherAfterBattleText
Route32TrainerHeader1:
	trainer EVENT_BEAT_ROUTE_32_TRAINER_1, 2, Route32YoungsterBattleText, Route32EndBattleText, Route32YoungsterAfterBattleText
	db -1 ; end

Route32FisherText:
	text_asm
	ld hl, Route32TrainerHeader0
	call TalkToTrainer
	jp TextScriptEnd

Route32FisherBattleText:
	text_far _Route32FisherBattleText
	text_end

Route32EndBattleText:
	text_far _Route32EndBattleText
	text_end

Route32FisherAfterBattleText:
	text_far _Route32FisherAfterBattleText
	text_end

Route32YoungsterText:
	text_asm
	ld hl, Route32TrainerHeader1
	call TalkToTrainer
	jp TextScriptEnd

Route32YoungsterBattleText:
	text_far _Route32YoungsterBattleText
	text_end

Route32YoungsterAfterBattleText:
	text_far _Route32YoungsterAfterBattleText
	text_end

Route32CooltrainerMText:
	text_far _Route32CooltrainerMText
	text_end

Route32GirlText:
	text_far _Route32GirlText
	text_end

Route32SignText:
	text_far _Route32SignText
	text_end

Route32RuinsSignText:
	text_far _Route32RuinsSignText
	text_end

Route32UnionSignText:
	text_far _Route32UnionSignText
	text_end

Route32PokecenterSignText:
	text_far _Route32PokecenterSignText
	text_end


Route33_Script:
	call EnableAutoTextBoxDrawing
	ld hl, Route33TrainerHeaders
	ld de, Route33_ScriptPointers
	ld a, [wRoute33CurScript]
	call ExecuteCurMapScriptInTable
	ld [wRoute33CurScript], a
	ret

Route33_ScriptPointers:
	def_script_pointers
	dw_const CheckFightingMapTrainers,              SCRIPT_ROUTE33_DEFAULT
	dw_const DisplayEnemyTrainerTextAndStartBattle, SCRIPT_ROUTE33_START_BATTLE
	dw_const EndTrainerBattle,                      SCRIPT_ROUTE33_END_BATTLE

Route33_TextPointers:
	def_text_pointers
	dw_const Route33HikerText,        TEXT_ROUTE33_HIKER
	dw_const Route33YoungsterText,    TEXT_ROUTE33_YOUNGSTER
	dw_const Route33CooltrainerFText, TEXT_ROUTE33_COOLTRAINER_F
	dw_const Route33SignText,         TEXT_ROUTE33_SIGN

Route33TrainerHeaders:
	def_trainers 1
Route33TrainerHeader0:
	trainer EVENT_BEAT_ROUTE_33_TRAINER_0, 2, Route33HikerBattleText, Route33EndBattleText, Route33HikerAfterBattleText
Route33TrainerHeader1:
	trainer EVENT_BEAT_ROUTE_33_TRAINER_1, 2, Route33YoungsterBattleText, Route33EndBattleText, Route33YoungsterAfterBattleText
	db -1 ; end

Route33HikerText:
	text_asm
	ld hl, Route33TrainerHeader0
	call TalkToTrainer
	jp TextScriptEnd

Route33HikerBattleText:
	text_far _Route33HikerBattleText
	text_end

Route33EndBattleText:
	text_far _Route33EndBattleText
	text_end

Route33HikerAfterBattleText:
	text_far _Route33HikerAfterBattleText
	text_end

Route33YoungsterText:
	text_asm
	ld hl, Route33TrainerHeader1
	call TalkToTrainer
	jp TextScriptEnd

Route33YoungsterBattleText:
	text_far _Route33YoungsterBattleText
	text_end

Route33YoungsterAfterBattleText:
	text_far _Route33YoungsterAfterBattleText
	text_end

Route33CooltrainerFText:
	text_far _Route33CooltrainerFText
	text_end

Route33SignText:
	text_far _Route33SignText
	text_end


AzaleaTown_Script:
	jp EnableAutoTextBoxDrawing

AzaleaTown_TextPointers:
	def_text_pointers
	dw_const AzaleaTownGrampsText,    TEXT_AZALEATOWN_GRAMPS
	dw_const AzaleaTownGirlText,      TEXT_AZALEATOWN_GIRL
	dw_const AzaleaTownLittleBoyText, TEXT_AZALEATOWN_LITTLE_BOY
	dw_const AzaleaTownFisherText,    TEXT_AZALEATOWN_FISHER
	dw_const AzaleaTownSignText,      TEXT_AZALEATOWN_SIGN
	dw_const AzaleaTownHouseSignText, TEXT_AZALEATOWN_HOUSE_SIGN
	dw_const AzaleaTownGymSignText,   TEXT_AZALEATOWN_GYM_SIGN
	dw_const AzaleaTownWellSignText,  TEXT_AZALEATOWN_WELL_SIGN
	dw_const AzaleaTownIlexSignText,  TEXT_AZALEATOWN_ILEX_SIGN

AzaleaTownGrampsText:
	text_far _AzaleaTownGrampsText
	text_end

AzaleaTownGirlText:
	text_far _AzaleaTownGirlText
	text_end

AzaleaTownLittleBoyText:
	text_far _AzaleaTownLittleBoyText
	text_end

AzaleaTownFisherText:
	text_far _AzaleaTownFisherText
	text_end

AzaleaTownSignText:
	text_far _AzaleaTownSignText
	text_end

AzaleaTownHouseSignText:
	text_far _AzaleaTownHouseSignText
	text_end

AzaleaTownGymSignText:
	text_far _AzaleaTownGymSignText
	text_end

AzaleaTownWellSignText:
	text_far _AzaleaTownWellSignText
	text_end

AzaleaTownIlexSignText:
	text_far _AzaleaTownIlexSignText
	text_end


Route34_Script:
	call EnableAutoTextBoxDrawing
	ld hl, Route34TrainerHeaders
	ld de, Route34_ScriptPointers
	ld a, [wRoute34CurScript]
	call ExecuteCurMapScriptInTable
	ld [wRoute34CurScript], a
	ret

Route34_ScriptPointers:
	def_script_pointers
	dw_const CheckFightingMapTrainers,              SCRIPT_ROUTE34_DEFAULT
	dw_const DisplayEnemyTrainerTextAndStartBattle, SCRIPT_ROUTE34_START_BATTLE
	dw_const EndTrainerBattle,                      SCRIPT_ROUTE34_END_BATTLE

Route34_TextPointers:
	def_text_pointers
	dw_const Route34YoungsterText,    TEXT_ROUTE34_YOUNGSTER
	dw_const Route34GirlText,         TEXT_ROUTE34_GIRL
	dw_const Route34GamblerText,      TEXT_ROUTE34_GAMBLER
	dw_const Route34CooltrainerMText, TEXT_ROUTE34_COOLTRAINER_M
	dw_const Route34SignText,         TEXT_ROUTE34_SIGN
	dw_const Route34TipsSignText,     TEXT_ROUTE34_TIPS_SIGN
	dw_const Route34DayCareSignText,  TEXT_ROUTE34_DAYCARE_SIGN

Route34TrainerHeaders:
	def_trainers 1
Route34TrainerHeader0:
	trainer EVENT_BEAT_ROUTE_34_TRAINER_0, 2, Route34YoungsterBattleText, Route34EndBattleText, Route34YoungsterAfterBattleText
Route34TrainerHeader1:
	trainer EVENT_BEAT_ROUTE_34_TRAINER_1, 2, Route34GirlBattleText, Route34EndBattleText, Route34GirlAfterBattleText
	db -1 ; end

Route34YoungsterText:
	text_asm
	ld hl, Route34TrainerHeader0
	call TalkToTrainer
	jp TextScriptEnd

Route34YoungsterBattleText:
	text_far _Route34YoungsterBattleText
	text_end

Route34EndBattleText:
	text_far _Route34EndBattleText
	text_end

Route34YoungsterAfterBattleText:
	text_far _Route34YoungsterAfterBattleText
	text_end

Route34GirlText:
	text_asm
	ld hl, Route34TrainerHeader1
	call TalkToTrainer
	jp TextScriptEnd

Route34GirlBattleText:
	text_far _Route34GirlBattleText
	text_end

Route34GirlAfterBattleText:
	text_far _Route34GirlAfterBattleText
	text_end

Route34GamblerText:
	text_far _Route34GamblerText
	text_end

Route34CooltrainerMText:
	text_far _Route34CooltrainerMText
	text_end

Route34SignText:
	text_far _Route34SignText
	text_end

Route34TipsSignText:
	text_far _Route34TipsSignText
	text_end

Route34DayCareSignText:
	text_far _Route34DayCareSignText
	text_end


GoldenrodCity_Script:
	jp EnableAutoTextBoxDrawing

GoldenrodCity_TextPointers:
	def_text_pointers
	dw_const GoldenrodCityGirlText,          TEXT_GOLDENRODCITY_GIRL
	dw_const GoldenrodCityMiddleAgedManText, TEXT_GOLDENRODCITY_MIDDLE_AGED_MAN
	dw_const GoldenrodCityGrampsText,        TEXT_GOLDENRODCITY_GRAMPS
	dw_const GoldenrodCityLittleGirlText,    TEXT_GOLDENRODCITY_LITTLE_GIRL
	dw_const GoldenrodCityLittleBoyText,     TEXT_GOLDENRODCITY_LITTLE_BOY
	dw_const GoldenrodCityStationSignText,   TEXT_GOLDENRODCITY_STATION_SIGN
	dw_const GoldenrodCityRadioSignText,     TEXT_GOLDENRODCITY_RADIO_SIGN
	dw_const GoldenrodCityDeptSignText,      TEXT_GOLDENRODCITY_DEPT_SIGN
	dw_const GoldenrodCityGymSignText,       TEXT_GOLDENRODCITY_GYM_SIGN

GoldenrodCityGirlText:
	text_far _GoldenrodCityGirlText
	text_end

GoldenrodCityMiddleAgedManText:
	text_far _GoldenrodCityMiddleAgedManText
	text_end

GoldenrodCityGrampsText:
	text_far _GoldenrodCityGrampsText
	text_end

GoldenrodCityLittleGirlText:
	text_far _GoldenrodCityLittleGirlText
	text_end

GoldenrodCityLittleBoyText:
	text_far _GoldenrodCityLittleBoyText
	text_end

GoldenrodCityStationSignText:
	text_far _GoldenrodCityStationSignText
	text_end

GoldenrodCityRadioSignText:
	text_far _GoldenrodCityRadioSignText
	text_end

GoldenrodCityDeptSignText:
	text_far _GoldenrodCityDeptSignText
	text_end

GoldenrodCityGymSignText:
	text_far _GoldenrodCityGymSignText
	text_end
