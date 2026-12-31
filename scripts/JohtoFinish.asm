; New Johto interiors and the Mahogany Rocket House story map.

CherrygroveGuideHouse_Script:
	jp EnableAutoTextBoxDrawing

CherrygroveGuideHouse_TextPointers:
	def_text_pointers
	dw_const CherrygroveGuideHouseGuideText, TEXT_CHERRYGROVEGUIDEHOUSE_GUIDE

CherrygroveGuideHouseGuideText:
	text_far _CherrygroveGuideHouseGuideText
	text_end


CherrygroveHouse_Script:
	jp EnableAutoTextBoxDrawing

CherrygroveHouse_TextPointers:
	def_text_pointers
	dw_const CherrygroveHouseGirlText, TEXT_CHERRYGROVEHOUSE_GIRL

CherrygroveHouseGirlText:
	text_far _CherrygroveHouseGirlText
	text_end


CherrygroveAcademy_Script:
	jp EnableAutoTextBoxDrawing

CherrygroveAcademy_TextPointers:
	def_text_pointers
	dw_const CherrygroveAcademyTeacherText, TEXT_CHERRYGROVEACADEMY_TEACHER
	dw_const CherrygroveAcademyStudentText, TEXT_CHERRYGROVEACADEMY_STUDENT

CherrygroveAcademyTeacherText:
	text_far _CherrygroveAcademyTeacherText
	text_end

CherrygroveAcademyStudentText:
	text_far _CherrygroveAcademyStudentText
	text_end


VioletHouse_Script:
	jp EnableAutoTextBoxDrawing

VioletHouse_TextPointers:
	def_text_pointers
	dw_const VioletHouseGrannyText, TEXT_VIOLETHOUSE_GRANNY

VioletHouseGrannyText:
	text_far _VioletHouseGrannyText
	text_end


VioletHouse2_Script:
	jp EnableAutoTextBoxDrawing

VioletHouse2_TextPointers:
	def_text_pointers
	dw_const VioletHouse2GirlText, TEXT_VIOLETHOUSE2_GIRL

VioletHouse2GirlText:
	text_far _VioletHouse2GirlText
	text_end


AzaleaKurtHouse_Script:
	jp EnableAutoTextBoxDrawing

AzaleaKurtHouse_TextPointers:
	def_text_pointers
	dw_const AzaleaKurtHouseKurtText, TEXT_AZALEAKURTHOUSE_KURT
	dw_const AzaleaKurtHouseYoungsterText, TEXT_AZALEAKURTHOUSE_YOUNGSTER

AzaleaKurtHouseKurtText:
	text_far _AzaleaKurtHouseKurtText
	text_end

AzaleaKurtHouseYoungsterText:
	text_far _AzaleaKurtHouseYoungsterText
	text_end


AzaleaHouse_Script:
	jp EnableAutoTextBoxDrawing

AzaleaHouse_TextPointers:
	def_text_pointers
	dw_const AzaleaHouseLittleBoyText, TEXT_AZALEAHOUSE_LITTLE_BOY

AzaleaHouseLittleBoyText:
	text_far _AzaleaHouseLittleBoyText
	text_end


GoldenrodBikeShop_Script:
	jp EnableAutoTextBoxDrawing

GoldenrodBikeShop_TextPointers:
	def_text_pointers
	dw_const GoldenrodBikeShopOwnerText, TEXT_GOLDENRODBIKESHOP_OWNER
	dw_const GoldenrodBikeShopYoungsterText, TEXT_GOLDENRODBIKESHOP_YOUNGSTER

GoldenrodBikeShopOwnerText:
	text_far _GoldenrodBikeShopOwnerText
	text_end

GoldenrodBikeShopYoungsterText:
	text_far _GoldenrodBikeShopYoungsterText
	text_end


GoldenrodFlowerShop_Script:
	jp EnableAutoTextBoxDrawing

GoldenrodFlowerShop_TextPointers:
	def_text_pointers
	dw_const GoldenrodFlowerShopGirlText, TEXT_GOLDENRODFLOWERSHOP_GIRL

GoldenrodFlowerShopGirlText:
	text_far _GoldenrodFlowerShopGirlText
	text_end


OlivineHouse_Script:
	jp EnableAutoTextBoxDrawing

OlivineHouse_TextPointers:
	def_text_pointers
	dw_const OlivineHouseFisherText, TEXT_OLIVINEHOUSE_FISHER

OlivineHouseFisherText:
	text_far _OlivineHouseFisherText
	text_end


CianwoodHouse_Script:
	jp EnableAutoTextBoxDrawing

CianwoodHouse_TextPointers:
	def_text_pointers
	dw_const CianwoodHouseGrannyText, TEXT_CIANWOODHOUSE_GRANNY

CianwoodHouseGrannyText:
	text_far _CianwoodHouseGrannyText
	text_end


MahoganyHouse_Script:
	jp EnableAutoTextBoxDrawing

MahoganyHouse_TextPointers:
	def_text_pointers
	dw_const MahoganyHouseManText, TEXT_MAHOGANYHOUSE_MAN

MahoganyHouseManText:
	text_far _MahoganyHouseManText
	text_end


MahoganyLodge_Script:
	jp EnableAutoTextBoxDrawing

MahoganyLodge_TextPointers:
	def_text_pointers
	dw_const MahoganyLodgeGentlemanText, TEXT_MAHOGANYLODGE_GENTLEMAN

MahoganyLodgeGentlemanText:
	text_far _MahoganyLodgeGentlemanText
	text_end


MahoganyRocketHouse_Script:
	call EnableAutoTextBoxDrawing
	ld hl, MahoganyRocketHouseTrainerHeaders
	ld de, MahoganyRocketHouse_ScriptPointers
	ld a, [wMahoganyRocketHouseCurScript]
	call ExecuteCurMapScriptInTable
	ld [wMahoganyRocketHouseCurScript], a
	ret

MahoganyRocketHouse_ScriptPointers:
	def_script_pointers
	dw_const CheckFightingMapTrainers,              SCRIPT_MAHOGANYROCKETHOUSE_DEFAULT
	dw_const DisplayEnemyTrainerTextAndStartBattle, SCRIPT_MAHOGANYROCKETHOUSE_START_BATTLE
	dw_const EndTrainerBattle,                      SCRIPT_MAHOGANYROCKETHOUSE_END_BATTLE

MahoganyRocketHouse_TextPointers:
	def_text_pointers
	dw_const MahoganyRocketHouseExecutiveText, TEXT_MAHOGANYROCKETHOUSE_EXECUTIVE
	dw_const MahoganyRocketHouseTerminalText,  TEXT_MAHOGANYROCKETHOUSE_TERMINAL

MahoganyRocketHouseTrainerHeaders:
	def_trainers 1
MahoganyRocketHouseTrainerHeader0:
	trainer EVENT_BEAT_MAHOGANY_EXECUTIVE, 2, MahoganyRocketHouseExecutiveBattleText, MahoganyRocketHouseExecutiveEndBattleText, MahoganyRocketHouseExecutiveAfterBattleText
	db -1 ; end

MahoganyRocketHouseExecutiveText:
	text_asm
	ld hl, MahoganyRocketHouseTrainerHeader0
	call TalkToTrainer
	jp TextScriptEnd

MahoganyRocketHouseExecutiveBattleText:
	text_far _MahoganyRocketHouseExecutiveBattleText
	text_end

MahoganyRocketHouseExecutiveEndBattleText:
	text_far _MahoganyRocketHouseExecutiveEndBattleText
	text_end

MahoganyRocketHouseExecutiveAfterBattleText:
	text_far _MahoganyRocketHouseExecutiveAfterBattleText
	text_end

MahoganyRocketHouseTerminalText:
	text_asm
	CheckEvent EVENT_GOLDENROD_CARRIER_OFF
	jr nz, .off
	CheckEvent EVENT_BEAT_MAHOGANY_EXECUTIVE
	jr z, .locked
	ld hl, .ReadyText
	jr .print
.locked
	ld hl, .LockedText
	jr .print
.off
	ld hl, .OffText
.print
	call PrintText
	jp TextScriptEnd

.LockedText:
	text_far _MahoganyRocketHouseTerminalLockedText
	text_end

.ReadyText:
	text_far _MahoganyRocketHouseTerminalReadyText
	text_end

.OffText:
	text_far _MahoganyRocketHouseTerminalOffText
	text_end


MahoganySchool_Script:
	jp EnableAutoTextBoxDrawing

MahoganySchool_TextPointers:
	def_text_pointers
	dw_const MahoganySchoolTeacherText, TEXT_MAHOGANYSCHOOL_TEACHER
	dw_const MahoganySchoolYoungsterText, TEXT_MAHOGANYSCHOOL_YOUNGSTER

MahoganySchoolTeacherText:
	text_far _MahoganySchoolTeacherText
	text_end

MahoganySchoolYoungsterText:
	text_far _MahoganySchoolYoungsterText
	text_end


BlackthornHouse_Script:
	jp EnableAutoTextBoxDrawing

BlackthornHouse_TextPointers:
	def_text_pointers
	dw_const BlackthornHouseGrampsText, TEXT_BLACKTHORNHOUSE_GRAMPS

BlackthornHouseGrampsText:
	text_far _BlackthornHouseGrampsText
	text_end


Route26House_Script:
	jp EnableAutoTextBoxDrawing

Route26House_TextPointers:
	def_text_pointers
	dw_const Route26HouseCooltrainerMText, TEXT_ROUTE26HOUSE_COOLTRAINER_M

Route26HouseCooltrainerMText:
	text_far _Route26HouseCooltrainerMText
	text_end


Route26House2_Script:
	jp EnableAutoTextBoxDrawing

Route26House2_TextPointers:
	def_text_pointers
	dw_const Route26House2LittleGirlText, TEXT_ROUTE26HOUSE2_LITTLE_GIRL

Route26House2LittleGirlText:
	text_far _Route26House2LittleGirlText
	text_end


Route27House_Script:
	jp EnableAutoTextBoxDrawing

Route27House_TextPointers:
	def_text_pointers
	dw_const Route27HouseFisherText, TEXT_ROUTE27HOUSE_FISHER

Route27HouseFisherText:
	text_far _Route27HouseFisherText
	text_end


Route30House_Script:
	jp EnableAutoTextBoxDrawing

Route30House_TextPointers:
	def_text_pointers
	dw_const Route30HouseGrannyText, TEXT_ROUTE30HOUSE_GRANNY

Route30HouseGrannyText:
	text_far _Route30HouseGrannyText
	text_end


Route34DayCare_Script:
	jp EnableAutoTextBoxDrawing

Route34DayCare_TextPointers:
	def_text_pointers
	dw_const Route34DayCareWomanText, TEXT_ROUTE34DAYCARE_WOMAN

Route34DayCareWomanText:
	text_far _Route34DayCareWomanText
	text_end


