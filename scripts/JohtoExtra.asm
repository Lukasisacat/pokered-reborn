SproutTower2F_Script:
	jp EnableAutoTextBoxDrawing

SproutTower2F_TextPointers:
	def_text_pointers
	dw_const SproutTower2FSageText,  TEXT_SPROUTTOWER2F_SAGE
	dw_const SproutTower2FSage2Text, TEXT_SPROUTTOWER2F_SAGE2
	dw_const SproutTower2FItemText,  TEXT_SPROUTTOWER2F_ITEM

SproutTower2FSageText:
	text_far _SproutTower2FSageText
	text_end

SproutTower2FSage2Text:
	text_far _SproutTower2FSage2Text
	text_end

SproutTower2FItemText:
	text_far _SproutTower2FItemText
	text_end


SproutTower3F_Script:
	jp EnableAutoTextBoxDrawing

SproutTower3F_TextPointers:
	def_text_pointers
	dw_const SproutTower3FElderText,  TEXT_SPROUTTOWER3F_ELDER
	dw_const SproutTower3FSage1Text,  TEXT_SPROUTTOWER3F_SAGE1
	dw_const SproutTower3FSage2Text,  TEXT_SPROUTTOWER3F_SAGE2
	dw_const SproutTower3FSage3Text,  TEXT_SPROUTTOWER3F_SAGE3
	dw_const SproutTower3FItem1Text,  TEXT_SPROUTTOWER3F_ITEM1
	dw_const SproutTower3FItem2Text,  TEXT_SPROUTTOWER3F_ITEM2
	dw_const SproutTower3FRivalText,  TEXT_SPROUTTOWER3F_RIVAL

SproutTower3FElderText:
	text_far _SproutTower3FElderText
	text_end

SproutTower3FSage1Text:
	text_far _SproutTower3FSage1Text
	text_end

SproutTower3FSage2Text:
	text_far _SproutTower3FSage2Text
	text_end

SproutTower3FSage3Text:
	text_far _SproutTower3FSage3Text
	text_end

SproutTower3FItem1Text:
	text_far _SproutTower3FItem1Text
	text_end

SproutTower3FItem2Text:
	text_far _SproutTower3FItem2Text
	text_end

SproutTower3FRivalText:
	text_asm
	CheckEvent EVENT_ILEX_RELAY_SHUTDOWN
	jr nz, .shutdown
	ld hl, .IntroText
	jr .print
.shutdown
	ld hl, .ShutdownText
.print
	call PrintText
	jp TextScriptEnd

.IntroText:
	text_far _SproutTower3FRivalText
	text_end

.ShutdownText:
	text_far _SproutTower3FRivalShutdownText
	text_end


SlowpokeWellB1F_Script:
	jp EnableAutoTextBoxDrawing

SlowpokeWellB1F_TextPointers:
	def_text_pointers
	dw_const SlowpokeWellB1FRocketText,  TEXT_SLOWPOKEWELLB1F_ROCKET
	dw_const SlowpokeWellB1FRocket2Text, TEXT_SLOWPOKEWELLB1F_ROCKET2
	dw_const SlowpokeWellB1FRocket3Text, TEXT_SLOWPOKEWELLB1F_ROCKET3
	dw_const SlowpokeWellB1FRocket4Text, TEXT_SLOWPOKEWELLB1F_ROCKET4
	dw_const SlowpokeWellB1FKurtText,    TEXT_SLOWPOKEWELLB1F_KURT
	dw_const SlowpokeWellB1FBoulderText, TEXT_SLOWPOKEWELLB1F_BOULDER
	dw_const SlowpokeWellB1FItemText,    TEXT_SLOWPOKEWELLB1F_ITEM

SlowpokeWellB1FRocketText:
	text_far _SlowpokeWellB1FRocketText
	text_end

SlowpokeWellB1FRocket2Text:
	text_far _SlowpokeWellB1FRocket2Text
	text_end

SlowpokeWellB1FRocket3Text:
	text_far _SlowpokeWellB1FRocket3Text
	text_end

SlowpokeWellB1FRocket4Text:
	text_far _SlowpokeWellB1FRocket4Text
	text_end

SlowpokeWellB1FKurtText:
	text_asm
	CheckEvent EVENT_ILEX_RELAY_SHUTDOWN
	jr nz, .shutdown
	ld hl, .IntroText
	jr .print
.shutdown
	ld hl, .ShutdownText
.print
	call PrintText
	jp TextScriptEnd

.IntroText:
	text_far _SlowpokeWellB1FKurtText
	text_end

.ShutdownText:
	text_far _SlowpokeWellB1FKurtShutdownText
	text_end

SlowpokeWellB1FBoulderText:
	text_far _SlowpokeWellB1FBoulderText
	text_end

SlowpokeWellB1FItemText:
	text_far _SlowpokeWellB1FItemText
	text_end


GoldenrodDeptStore2F_Script:
	jp EnableAutoTextBoxDrawing

GoldenrodDeptStore2F_TextPointers:
	def_text_pointers
	dw_const GoldenrodDeptStore2FClerkText,       TEXT_GOLDENRODDEPTSTORE2F_CLERK
	dw_const GoldenrodDeptStore2FClerk2Text,      TEXT_GOLDENRODDEPTSTORE2F_CLERK2
	dw_const GoldenrodDeptStore2FYoungsterText,   TEXT_GOLDENRODDEPTSTORE2F_YOUNGSTER
	dw_const GoldenrodDeptStore2FCooltrainerFText, TEXT_GOLDENRODDEPTSTORE2F_COOLTRAINER_F
	dw_const GoldenrodDeptStore2FGentlemanText,   TEXT_GOLDENRODDEPTSTORE2F_GENTLEMAN

GoldenrodDeptStore2FClerkText:
	text_far _GoldenrodDeptStore2FClerkText
	text_end

GoldenrodDeptStore2FClerk2Text:
	text_far _GoldenrodDeptStore2FClerk2Text
	text_end

GoldenrodDeptStore2FYoungsterText:
	text_far _GoldenrodDeptStore2FYoungsterText
	text_end

GoldenrodDeptStore2FCooltrainerFText:
	text_far _GoldenrodDeptStore2FCooltrainerFText
	text_end

GoldenrodDeptStore2FGentlemanText:
	text_far _GoldenrodDeptStore2FGentlemanText
	text_end


GoldenrodDeptStore3F_Script:
	jp EnableAutoTextBoxDrawing

GoldenrodDeptStore3F_TextPointers:
	def_text_pointers
	dw_const GoldenrodDeptStore3FClerkText,     TEXT_GOLDENRODDEPTSTORE3F_CLERK
	dw_const GoldenrodDeptStore3FSuperNerdText, TEXT_GOLDENRODDEPTSTORE3F_SUPER_NERD
	dw_const GoldenrodDeptStore3FRockerText,    TEXT_GOLDENRODDEPTSTORE3F_ROCKER

GoldenrodDeptStore3FClerkText:
	text_far _GoldenrodDeptStore3FClerkText
	text_end

GoldenrodDeptStore3FSuperNerdText:
	text_far _GoldenrodDeptStore3FSuperNerdText
	text_end

GoldenrodDeptStore3FRockerText:
	text_far _GoldenrodDeptStore3FRockerText
	text_end


GoldenrodRadioTower2F_Script:
	jp EnableAutoTextBoxDrawing

GoldenrodRadioTower2F_TextPointers:
	def_text_pointers
	dw_const GoldenrodRadioTower2FProducerText,   TEXT_GOLDENRODRADIOTOWER2F_PRODUCER
	dw_const GoldenrodRadioTower2FTeacherText,    TEXT_GOLDENRODRADIOTOWER2F_TEACHER
	dw_const GoldenrodRadioTower2FRocket1Text,    TEXT_GOLDENRODRADIOTOWER2F_ROCKET1
	dw_const GoldenrodRadioTower2FRocket2Text,    TEXT_GOLDENRODRADIOTOWER2F_ROCKET2
	dw_const GoldenrodRadioTower2FRocket3Text,    TEXT_GOLDENRODRADIOTOWER2F_ROCKET3
	dw_const GoldenrodRadioTower2FRocketGirlText, TEXT_GOLDENRODRADIOTOWER2F_ROCKET_GIRL
	dw_const GoldenrodRadioTower2FBlackBelt1Text, TEXT_GOLDENRODRADIOTOWER2F_BLACK_BELT1
	dw_const GoldenrodRadioTower2FBlackBelt2Text, TEXT_GOLDENRODRADIOTOWER2F_BLACK_BELT2
	dw_const GoldenrodRadioTower2FJigglypuffText, TEXT_GOLDENRODRADIOTOWER2F_JIGGLYPUFF
	dw_const GoldenrodRadioTower2FConsoleText, TEXT_GOLDENRODRADIOTOWER2F_CONSOLE

GoldenrodRadioTower2FProducerText:
	text_asm
	CheckEvent EVENT_GOLDENROD_CARRIER_OFF
	jr nz, .carrier_off
	CheckEvent EVENT_ILEX_RELAY_SHUTDOWN
	jr nz, .shutdown
	ld hl, .LiveText
	jr .print
.carrier_off
	ld hl, .CarrierOffText
	jr .print
.shutdown
	ld hl, .ShutdownText
.print
	call PrintText
	jp TextScriptEnd

.LiveText:
	text_far _GoldenrodRadioTower2FProducerText
	text_end

.ShutdownText:
	text_far _GoldenrodRadioTower2FProducerShutdownText
	text_end

.CarrierOffText:
	text_far _GoldenrodRadioTower2FProducerCarrierOffText
	text_end

GoldenrodRadioTower2FTeacherText:
	text_far _GoldenrodRadioTower2FTeacherText
	text_end

GoldenrodRadioTower2FRocket1Text:
	text_far _GoldenrodRadioTower2FRocket1Text
	text_end

GoldenrodRadioTower2FRocket2Text:
	text_far _GoldenrodRadioTower2FRocket2Text
	text_end

GoldenrodRadioTower2FRocket3Text:
	text_far _GoldenrodRadioTower2FRocket3Text
	text_end

GoldenrodRadioTower2FRocketGirlText:
	text_asm
	CheckEvent EVENT_GOLDENROD_CARRIER_OFF
	jr nz, .carrier_off
	CheckEvent EVENT_ILEX_RELAY_SHUTDOWN
	jr nz, .shutdown
	ld hl, .LiveText
	jr .print
.carrier_off
	ld hl, .CarrierOffText
	jr .print
.shutdown
	ld hl, .ShutdownText
.print
	call PrintText
	jp TextScriptEnd

.LiveText:
	text_far _GoldenrodRadioTower2FRocketGirlText
	text_end

.ShutdownText:
	text_far _GoldenrodRadioTower2FRocketGirlShutdownText
	text_end

.CarrierOffText:
	text_far _GoldenrodRadioTower2FRocketGirlCarrierOffText
	text_end

GoldenrodRadioTower2FBlackBelt1Text:
	text_far _GoldenrodRadioTower2FBlackBelt1Text
	text_end

GoldenrodRadioTower2FBlackBelt2Text:
	text_far _GoldenrodRadioTower2FBlackBelt2Text
	text_end

GoldenrodRadioTower2FJigglypuffText:
	text_far _GoldenrodRadioTower2FJigglypuffText
	text_end

GoldenrodRadioTower2FConsoleText:
	text_asm
	CheckEvent EVENT_GOLDENROD_CARRIER_OFF
	jr nz, .off
	CheckEvent EVENT_ILEX_RELAY_SHUTDOWN
	jr z, .locked
	CheckEvent EVENT_ECRUTEAK_ROCKET_REWARD
	jr z, .locked
	CheckEvent EVENT_BEAT_MAHOGANY_EXECUTIVE
	jr z, .locked
	ld hl, .PromptText
	call PrintText
	call YesNoChoice
	ld a, [wCurrentMenuItem]
	and a
	jr nz, .keep
	SetEvent EVENT_GOLDENROD_CARRIER_OFF
	ld hl, .DoneText
	call PrintText
	jp TextScriptEnd
.keep
	ld hl, .KeepText
	call PrintText
	jp TextScriptEnd
.locked
	ld hl, .LockedText
	call PrintText
	jp TextScriptEnd
.off
	ld hl, .OffText
	call PrintText
	jp TextScriptEnd

.LockedText:
	text_far _GoldenrodRadioTower2FConsoleLockedText
	text_end

.PromptText:
	text_far _GoldenrodRadioTower2FConsolePromptText
	text_end

.DoneText:
	text_far _GoldenrodRadioTower2FConsoleDoneText
	text_end

.KeepText:
	text_far _GoldenrodRadioTower2FConsoleKeepText
	text_end

.OffText:
	text_far _GoldenrodRadioTower2FConsoleOffText
	text_end


VioletPokecenter_Script:
	jp EnableAutoTextBoxDrawing

VioletPokecenter_TextPointers:
	def_text_pointers
	dw_const VioletPokecenterNurseText, TEXT_VIOLETPOKECENTER_NURSE

VioletPokecenterNurseText:
	script_pokecenter_nurse


VioletMart_Script:
	jp EnableAutoTextBoxDrawing

VioletMart_TextPointers:
	def_text_pointers
	dw_const VioletMartClerkText, TEXT_VIOLETMART_CLERK

VioletMartClerkText:
	script_mart POKE_BALL, POTION, ANTIDOTE, PARLYZ_HEAL, BURN_HEAL
