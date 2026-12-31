IlexShrineVault_Script:
	jp EnableAutoTextBoxDrawing

IlexShrineVault_TextPointers:
	def_text_pointers
	dw_const IlexShrineVaultKeeperText,    TEXT_ILEXSHRINEVAULT_KEEPER
	dw_const IlexShrineVaultScientistText, TEXT_ILEXSHRINEVAULT_SCIENTIST

IlexShrineVaultKeeperText:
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
	ld hl, .IntroText
.print
	call PrintText
	jp TextScriptEnd

.IntroText:
	text_far _IlexShrineVaultKeeperIntroText
	text_end

.RelayText:
	text_far _IlexShrineVaultKeeperRelayText
	text_end

.FinalText:
	text_far _IlexShrineVaultKeeperFinalText
	text_end

IlexShrineVaultScientistText:
	text_asm
	CheckEvent EVENT_ILEX_RELAY_SHUTDOWN
	jr nz, .shutdown
	ld hl, .LiveText
	jr .print
.shutdown
	ld hl, .ShutdownText
.print
	call PrintText
	jp TextScriptEnd

.LiveText:
	text_far _IlexShrineVaultScientistLiveText
	text_end

.ShutdownText:
	text_far _IlexShrineVaultScientistShutdownText
	text_end


TinTower3F_Script:
	jp EnableAutoTextBoxDrawing

TinTower3F_TextPointers:
	def_text_pointers
	dw_const TinTower3FSage1Text, TEXT_TINTOWER3F_SAGE1
	dw_const TinTower3FSage2Text, TEXT_TINTOWER3F_SAGE2

TinTower3FSage1Text:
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
	ld hl, .IntroText
.print
	call PrintText
	jp TextScriptEnd

.IntroText:
	text_far _TinTower3FSage1IntroText
	text_end

.RelayText:
	text_far _TinTower3FSage1RelayText
	text_end

.FinalText:
	text_far _TinTower3FSage1FinalText
	text_end

TinTower3FSage2Text:
	text_far _TinTower3FSage2Text
	text_end


TinTower4F_Script:
	jp EnableAutoTextBoxDrawing

TinTower4F_TextPointers:
	def_text_pointers
	dw_const TinTower4FElderText, TEXT_TINTOWER4F_ELDER
	dw_const TinTower4FSageText,  TEXT_TINTOWER4F_SAGE
	dw_const TinTower4FAltarText, TEXT_TINTOWER4F_ALTAR

TinTower4FElderText:
	text_asm
	CheckEvent EVENT_GOLDENROD_CARRIER_OFF
	jr z, .carrier_live
	ld hl, .CarrierOffText
	jr .print
.carrier_live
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
	ld hl, .IntroText
.print
	call PrintText
	jp TextScriptEnd

.CarrierOffText:
	text_far _TinTower4FElderCarrierOffText
	text_end

.IntroText:
	text_far _TinTower4FElderIntroText
	text_end

.RelayText:
	text_far _TinTower4FElderRelayText
	text_end

.FinalText:
	text_far _TinTower4FElderFinalText
	text_end

TinTower4FSageText:
	text_far _TinTower4FSageText
	text_end

TinTower4FAltarText:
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
	text_far _TinTower4FAltarLiveText
	text_end

.CalmText:
	text_far _TinTower4FAltarCalmText
	text_end
