TryLoadSaveFile:
	call ClearScreen
	call LoadFontTilePatterns
	call LoadTextBoxTilePatterns
	call LoadMainData
	jr c, .badsum
	call LoadCurrentBoxData
	jr c, .badsum
	call LoadPartyAndDexData
	jr c, .badsum
	ld a, $2 ; good checksum
	jr .done
.badsum
	ld hl, wStatusFlags5
	push hl
	set BIT_NO_TEXT_DELAY, [hl]
	ld hl, FileDataDestroyedText
	call PrintText
	ld c, 100
	call DelayFrames
	pop hl
	res BIT_NO_TEXT_DELAY, [hl]
	ld a, $1 ; bad checksum
.done
	ld [wSaveFileStatus], a
	ret

FileDataDestroyedText:
	text_far _FileDataDestroyedText
	text_end

LoadMainData:
	ld a, RAMG_SRAM_ENABLE
	ld [rRAMG], a
	ld a, BMODE_ADVANCED
	ld [rBMODE], a
	ASSERT BANK("Save Data") == BMODE_ADVANCED
	ld [rRAMB], a
; This vc_hook does not have to be in any particular location.
; It is defined here because it refers to the same labels as the two lines below.
	vc_hook Unknown_save_limit
	call ConvertOldSaveFormat
	ld hl, sGameData
	ld bc, sGameDataEnd - sGameData
	call CalcCheckSum
	ld c, a
	ld a, [sMainDataCheckSum]
	cp c
	jp z, .checkSumMatched

; Try the legacy A9 layout (older Pokedex, channel unions and coin flags).
	call ConvertLegacySaveFormat
	ld hl, sGameData
	ld bc, sGameDataEnd - sGameData
	call CalcCheckSum
	ld c, a
	ld a, [sMainDataCheckSum]
	cp c
	jp nz, CheckSumFailed

.checkSumMatched
	ld hl, sPlayerName
	ld de, wPlayerName
	ld bc, NAME_LENGTH
	call CopyData
	ld hl, sMainData
	ld de, wMainDataStart
	ld bc, wMainDataEnd - wMainDataStart
	call CopyData
	ld hl, wCurMapTileset
	res BIT_NO_PREVIOUS_MAP, [hl]
	ld hl, sSpriteData
	ld de, wSpriteDataStart
	ld bc, wSpriteDataEnd - wSpriteDataStart
	call CopyData
	ld a, [sTileAnimations]
	ldh [hTileAnimations], a

; this part is redundant, LoadCurrentBoxData is always called next
	ld hl, sCurBoxData
	ld de, wBoxDataStart
	ld bc, wBoxDataEnd - wBoxDataStart
	call CopyData

	and a
	jp GoodCheckSum

LoadCurrentBoxData:
	ld a, RAMG_SRAM_ENABLE
	ld [rRAMG], a
	ld a, BMODE_ADVANCED
	ld [rBMODE], a
	ASSERT BANK("Save Data") == BMODE_ADVANCED
	ld [rRAMB], a
	ld hl, sGameData
	ld bc, sGameDataEnd - sGameData
	call CalcCheckSum
	ld c, a
	ld a, [sMainDataCheckSum]
	cp c
	jr nz, CheckSumFailed
	ld hl, sCurBoxData
	ld de, wBoxDataStart
	ld bc, wBoxDataEnd - wBoxDataStart
	call CopyData
	and a
	jp GoodCheckSum

LoadPartyAndDexData:
	ld a, RAMG_SRAM_ENABLE
	ld [rRAMG], a
	ld a, BMODE_ADVANCED
	ld [rBMODE], a
	ASSERT BANK("Save Data") == BMODE_ADVANCED
	ld [rRAMB], a
	ld hl, sGameData
	ld bc, sGameDataEnd - sGameData
	call CalcCheckSum
	ld c, a
	ld a, [sMainDataCheckSum]
	cp c
	jp nz, CheckSumFailed
	ld hl, sPartyData
	ld de, wPartyDataStart
	ld bc, wPartyDataEnd - wPartyDataStart
	call CopyData
	ld hl, sMainData
	ld de, wPokedexOwned
	ld bc, wPokedexSeenEnd - wPokedexOwned
	call CopyData
	and a
	jp GoodCheckSum

CheckSumFailed:
	scf
	; fallthrough

GoodCheckSum:
	ld a, BMODE_SIMPLE ; preserve flags
	ld [rBMODE], a
	ASSERT RAMG_SRAM_DISABLE == BMODE_SIMPLE
	ld [rRAMG], a
	ret

TryLoadSaveFileIgnoreChecksum: ; unreferenced
; don't update wSaveFileStatus upon success or failure
; don't display warning in case of failed checksum
	call LoadMainData
	call LoadCurrentBoxData
	jp LoadPartyAndDexData

SaveMenu:
	farcall PrintSaveScreenText
	ld hl, WouldYouLikeToSaveText
	call SaveTheGame_YesOrNo
	and a   ;|0 = Yes|1 = No|
	ret nz
	ld a, [wSaveFileStatus]
	dec a
	jr z, .save
	call CheckPreviousSaveFile
	jr z, .save
	ld hl, OlderFileWillBeErasedText
	call SaveTheGame_YesOrNo
	and a
	ret nz
.save
	call SaveGameData
	hlcoord 1, 13
	lb bc, 4, 18
	call ClearScreenArea
	hlcoord 1, 14
	ld de, NowSavingString
	call PlaceString
	ld c, 120
	call DelayFrames
	ld hl, GameSavedText
	call PrintText
	ld a, SFX_SAVE
	call PlaySoundWaitForCurrent
	call WaitForSoundToFinish
	ld c, 30
	jp DelayFrames

NowSavingString:
	db "Now saving...@"

SaveTheGame_YesOrNo:
	call PrintText
	hlcoord 0, 7
	lb bc, 8, 1
	ld a, TWO_OPTION_MENU
	ld [wTextBoxID], a
	call DisplayTextBoxID
	ld a, [wCurrentMenuItem]
	ret

WouldYouLikeToSaveText:
	text_far _WouldYouLikeToSaveText
	text_end

GameSavedText:
	text_far _GameSavedText
	text_end

OlderFileWillBeErasedText:
	text_far _OlderFileWillBeErasedText
	text_end

SaveMainData:
	ld a, RAMG_SRAM_ENABLE
	ld [rRAMG], a
	ld a, BMODE_ADVANCED
	ld [rBMODE], a
	ASSERT BANK("Save Data") == BMODE_ADVANCED
	ld [rRAMB], a

	ld a, SAVE_FORMAT_MAGIC_1
	ld [sSaveFormatVersion], a
	ld a, SAVE_FORMAT_MAGIC_2
	ld [sSaveFormatVersion2], a

	ld hl, wPlayerName
	ld de, sPlayerName
	ld bc, NAME_LENGTH
	call CopyData
	ld hl, wMainDataStart
	ld de, sMainData
	ld bc, wMainDataEnd - wMainDataStart
	call CopyData
	ld hl, wSpriteDataStart
	ld de, sSpriteData
	ld bc, wSpriteDataEnd - wSpriteDataStart
	call CopyData

; this part is redundant, SaveCurrentBoxData is always called next
	ld hl, wBoxDataStart
	ld de, sCurBoxData
	ld bc, wBoxDataEnd - wBoxDataStart
	call CopyData

	ldh a, [hTileAnimations]
	ld [sTileAnimations], a
	ld hl, sGameData
	ld bc, sGameDataEnd - sGameData
	call CalcCheckSum
	ld [sMainDataCheckSum], a
	xor a
	ld [rBMODE], a
	ld [rRAMG], a
	ret

SaveCurrentBoxData:
	ld a, RAMG_SRAM_ENABLE
	ld [rRAMG], a
	ld a, BMODE_ADVANCED
	ld [rBMODE], a
	ASSERT BANK("Save Data") == BMODE_ADVANCED
	ld [rRAMB], a
	ld hl, wBoxDataStart
	ld de, sCurBoxData
	ld bc, wBoxDataEnd - wBoxDataStart
	call CopyData
	ld hl, sGameData
	ld bc, sGameDataEnd - sGameData
	call CalcCheckSum
	ld [sMainDataCheckSum], a
	xor a
	ld [rBMODE], a
	ld [rRAMG], a
	ret

SavePartyAndDexData:
	ld a, RAMG_SRAM_ENABLE
	ld [rRAMG], a
	ld a, BMODE_ADVANCED
	ld [rBMODE], a
	ASSERT BANK("Save Data") == BMODE_ADVANCED
	ld [rRAMB], a
	ld hl, wPartyDataStart
	ld de, sPartyData
	ld bc, wPartyDataEnd - wPartyDataStart
	call CopyData
	ld hl, wPokedexOwned ; pokédex only
	ld de, sMainData
	ld bc, wPokedexSeenEnd - wPokedexOwned
	call CopyData
	ld hl, sGameData
	ld bc, sGameDataEnd - sGameData
	call CalcCheckSum
	ld [sMainDataCheckSum], a
	xor a
	ld [rBMODE], a
	ld [rRAMG], a
	ret

SaveGameData::
	ld a, $2
	ld [wSaveFileStatus], a
	call SaveMainData
	call SaveCurrentBoxData
	jp SavePartyAndDexData

DEF SAVE_FORMAT_MAGIC_1 EQU $A9
DEF SAVE_FORMAT_MAGIC_2 EQU $5B
DEF SAVE_FORMAT_OLD_MAGIC_1 EQU $A7
DEF SAVE_FORMAT_OLD_MAGIC_2 EQU $5A
; Pokedex flag areas (owned + seen bit arrays):
;   oldest saves: 19 + 19 = 38 bytes
;   previous saves: 22 + 22 = 44 bytes (176 Pokedex entries)
;   A8 saves: 24 + 24 = 48 bytes
;   current saves: 32 + 32 = 64 bytes (251 Pokedex entries)
DEF SAVE_DEX_SIZE_OLD2 EQU 38
DEF SAVE_DEX_SIZE_OLD1 EQU 44
DEF SAVE_DEX_SIZE_A8 EQU 48
DEF SAVE_DEX_SIZE_NEW EQU 64

ConvertOldSaveFormat:
	ld a, [sSaveFormatVersion]
	cp SAVE_FORMAT_MAGIC_1
	jr nz, .oldFormat
	ld a, [sSaveFormatVersion2]
	cp SAVE_FORMAT_MAGIC_2
	ret z
.oldFormat
	ld a, [sSaveFormatVersion]
	cp $A8
	jr nz, .checkOld1
	ld a, [sSaveFormatVersion2]
	cp SAVE_FORMAT_MAGIC_2
	jr z, .formatA8
	jr .formatOld2
.checkOld1
	ld a, [sSaveFormatVersion]
	cp SAVE_FORMAT_OLD_MAGIC_1
	jr nz, .formatOld2
	ld a, [sSaveFormatVersion2]
	cp SAVE_FORMAT_OLD_MAGIC_2
	jr nz, .formatOld2
	ld b, SAVE_DEX_SIZE_OLD1
	ld c, SAVE_DEX_SIZE_NEW - SAVE_DEX_SIZE_OLD1
	jr .haveFormat
.formatA8
	ld b, SAVE_DEX_SIZE_A8
	ld c, SAVE_DEX_SIZE_NEW - SAVE_DEX_SIZE_A8
	jr .haveFormat
.formatOld2
	ld b, SAVE_DEX_SIZE_OLD2
	ld c, SAVE_DEX_SIZE_NEW - SAVE_DEX_SIZE_OLD2
.haveFormat
; Step 1: move sections after Main Data forward by delta = 43 + dexDiff.
	ld a, 43
	add c
	ld d, a
	push bc
	ld bc, sGameDataEnd - sSpriteData
	ld hl, sGameDataEnd - 1
	ld a, LOW(sGameDataEnd)
	sub d
	ld e, a
	ld a, HIGH(sGameDataEnd)
	sbc 0
	ld d, a
	dec de
.shiftTailLoop
	ld a, [de]
	ld [hl], a
	dec de
	dec hl
	dec bc
	ld a, b
	or c
	jr nz, .shiftTailLoop
	pop bc
; Step 2: move non-dex Main Data from old dex size to offset 48.
	push bc
	ld de, sMainData
	ld a, e
	add b
	ld e, a
	ld a, d
	adc 0
	ld d, a
	ld hl, (wMainDataEnd - wMainDataStart) - 43 - SAVE_DEX_SIZE_NEW - 1
	add hl, de
	ld d, h
	ld e, l
	ld a, e
	add c
	ld l, a
	ld a, d
	adc 0
	ld h, a
	ld bc, (wMainDataEnd - wMainDataStart) - 43 - SAVE_DEX_SIZE_NEW
.moveMainLoop
	ld a, [de]
	ld [hl], a
	dec de
	dec hl
	dec bc
	ld a, b
	or c
	jr nz, .moveMainLoop
	pop bc
; Step 3: insert null bytes for 16-bit map fields.
	ld de, sMainData + (wMainDataEnd - wMainDataStart) - 43
	ld hl, sMainData + (wCurMap - wMainDataStart) + 1
	call InsertZeroByte
	ld hl, sMainData + (wLastMap - wMainDataStart) + 1
	call InsertZeroByte
	ld hl, sMainData + (wNorthConnectedMap - wMainDataStart) + 1
	call InsertZeroByte
	ld hl, sMainData + (wSouthConnectedMap - wMainDataStart) + 1
	call InsertZeroByte
	ld hl, sMainData + (wWestConnectedMap - wMainDataStart) + 1
	call InsertZeroByte
	ld hl, sMainData + (wEastConnectedMap - wMainDataStart) + 1
	call InsertZeroByte
	push bc
	ld hl, sMainData + (wWarpEntries - wMainDataStart) + 4
	ld b, MAX_WARP_EVENTS
.convWarpLoop
	call InsertZeroByte
	ld a, l
	add 5
	ld l, a
	jr nc, .convWarpNoCarry
	inc h
.convWarpNoCarry
	dec b
	jr nz, .convWarpLoop
	pop bc
	ld hl, sMainData + (wLastBlackoutMap - wMainDataStart) + 1
	call InsertZeroByte
	ld hl, sMainData + (wDestinationMap - wMainDataStart) + 1
	call InsertZeroByte
	ld hl, sMainData + (wDungeonWarpDestinationMap - wMainDataStart) + 1
	call InsertZeroByte
	ld hl, sMainData + (wWarpedFromWhichMap - wMainDataStart) + 1
	call InsertZeroByte
	ld hl, sMainData + (wWarpedFromWhichMap - wMainDataStart) + 1
	call InsertZeroByte
; Step 4: expand old Pokedex flag arrays to 32 owned + 32 seen bytes.
	ld a, b
	cp SAVE_DEX_SIZE_NEW
	jr z, .dexDone
	ld a, b
	srl a
	ld c, a
	ld hl, sMainData
	ld a, l
	add b
	ld l, a
	jr nc, .noCarry3
	inc h
.noCarry3
	dec hl
	ld a, SAVE_DEX_SIZE_NEW / 2
	sub c
	ld b, a
	ld a, l
	add b
	ld e, a
	ld a, h
	adc 0
	ld d, a
	ld b, c
.moveSeenLoop
	ld a, [hld]
	ld [de], a
	dec de
	dec b
	jr nz, .moveSeenLoop
	ld hl, sMainData
	ld a, l
	add c
	ld l, a
	jr nc, .noCarry4
	inc h
.noCarry4
	ld a, SAVE_DEX_SIZE_NEW / 2
	sub c
	ld b, a
	xor a
.zeroOwnedLoop
	ld [hli], a
	dec b
	jr nz, .zeroOwnedLoop
	ld hl, sMainData + SAVE_DEX_SIZE_NEW / 2
	ld a, l
	add c
	ld l, a
	jr nc, .noCarry5
	inc h
.noCarry5
	ld a, SAVE_DEX_SIZE_NEW / 2
	sub c
	ld b, a
	xor a
.zeroSeenLoop
	ld [hli], a
	dec b
	jr nz, .zeroSeenLoop
.dexDone
	ld a, SAVE_FORMAT_MAGIC_1
	ld [sSaveFormatVersion], a
	ld a, SAVE_FORMAT_MAGIC_2
	ld [sSaveFormatVersion2], a
	ld hl, sGameData
	ld bc, sGameDataEnd - sGameData
	call CalcCheckSum
	ld [sMainDataCheckSum], a
	ret

; Convert old saves that already have magic $A9/$5B and 16-bit map fields but
; use the older layout: 48-byte Pokedex, 128-byte channel unions and 7-byte
; hidden coin flags. The old checksum is $2D (45) bytes after the new one.
DEF LEGACY_MAIN_DELTA EQU 45
ConvertLegacySaveFormat:
	ld a, [sSaveFormatVersion]
	cp SAVE_FORMAT_MAGIC_1
	ret nz
	ld a, [sSaveFormatVersion2]
	cp SAVE_FORMAT_MAGIC_2
	ret nz
; Validate the old checksum before changing anything.
	ld hl, sGameData
	ld bc, (sGameDataEnd - sGameData) + LEGACY_MAIN_DELTA
	call CalcCheckSum
	ld c, a
	ld a, [sMainDataCheckSum + LEGACY_MAIN_DELTA]
	cp c
	ret nz
; Copy hidden coin flags (old 7 bytes -> new 2 bytes).
	ld hl, sMainData + (wObtainedHiddenCoinsFlags - wMainDataStart) + 40
	ld de, sMainData + (wObtainedHiddenCoinsFlags - wMainDataStart)
	ld bc, 2
	call CopyLegacyForward
; Copy hidden item flags (14 bytes).
	ld hl, sMainData + (wObtainedHiddenItemsFlags - wMainDataStart) + 40
	ld de, sMainData + (wObtainedHiddenItemsFlags - wMainDataStart)
	ld bc, 14
	call CopyLegacyForward
; Copy the tail after the hidden flags down by 45 bytes.
	ld hl, sMainData + (wWalkBikeSurfState - wMainDataStart) + LEGACY_MAIN_DELTA
	ld de, sMainData + (wWalkBikeSurfState - wMainDataStart)
	ld bc, (wMainDataEnd - wMainDataStart) - (wWalkBikeSurfState - wMainDataStart)
	call CopyLegacyForward
; Shrink the two 128-byte channel unions to 100 bytes (keep first 50 of each channel).
	ld hl, sMainData + (wGameProgressFlagsEnd - wMainDataStart) + 12 + 64
	ld de, sMainData + (wGameProgressFlagsEnd - wMainDataStart) + 50
	ld bc, 50
	call CopyLegacyForward
	ld hl, sMainData + (wGameProgressFlagsEnd - wMainDataStart) + 12
	ld de, sMainData + (wGameProgressFlagsEnd - wMainDataStart)
	ld bc, 50
	call CopyLegacyForward
; Copy the region between the two channel unions.
	ld hl, sMainData + (wNumSigns - wMainDataStart) + 12
	ld de, sMainData + (wNumSigns - wMainDataStart)
	ld bc, 0x1c0
	call CopyLegacyForward
; Shrink the first channel union (keep first 50 of each channel).
	ld hl, sMainData + (wChannel5 - wMainDataStart) - 16 + 64
	ld de, sMainData + (wChannel5 - wMainDataStart) + 50
	ld bc, 50
	call CopyLegacyBackward
	ld hl, sMainData + (wChannel5 - wMainDataStart) - 16
	ld de, sMainData + (wChannel5 - wMainDataStart)
	ld bc, 50
	call CopyLegacyBackward
; Move the region before the first union up by 16 bytes (new Pokedex size).
	ld hl, sMainData + 0x30
	ld de, sMainData + 0x40
	ld bc, 0x139
	call CopyLegacyBackward
; Expand Pokedex owned/seen arrays from 24+24 to 32+32 bytes.
	ld hl, sMainData + 0x18
	ld de, sMainData + 0x20
	ld bc, 24
	call CopyLegacyBackward
	ld hl, sMainData + 0x18
	ld bc, 8
	call ZeroLegacyBytes
	ld hl, sMainData + 0x38
	ld bc, 8
	call ZeroLegacyBytes
; Move sprite, party, box and checksum data down by 45 bytes.
	ld hl, sMainData + (wMainDataEnd - wMainDataStart) + LEGACY_MAIN_DELTA
	ld de, sMainData + (wMainDataEnd - wMainDataStart)
	ld bc, (sMainDataCheckSum + LEGACY_MAIN_DELTA) - (sMainData + (wMainDataEnd - wMainDataStart) + LEGACY_MAIN_DELTA)
	call CopyLegacyForward
; Recompute the new checksum.
	ld hl, sGameData
	ld bc, sGameDataEnd - sGameData
	call CalcCheckSum
	ld [sMainDataCheckSum], a
	ret

CopyLegacyForward:
	ld a, [hli]
	ld [de], a
	inc de
	dec bc
	ld a, b
	or c
	jr nz, CopyLegacyForward
	ret

; hl = source end, de = destination end, bc = length.
CopyLegacyBackward:
	push bc
	dec bc
	add hl, bc
	push hl
	ld h, d
	ld l, e
	add hl, bc
	ld d, h
	ld e, l
	pop hl
	pop bc
.loop
	ld a, [hld]
	ld [de], a
	dec de
	dec bc
	ld a, b
	or c
	jr nz, .loop
	ret

ZeroLegacyBytes:
	xor a
.loop
	ld [hli], a
	dec bc
	ld a, b
	or c
	jr nz, .loop
	ret

InsertZeroByte:
	push de
	dec de
.izLoop
	ld a, [de]
	inc de
	ld [de], a
	dec de
	ld a, e
	cp l
	jr nz, .izNext
	ld a, d
	cp h
	jr z, .izDone
.izNext
	dec de
	jr .izLoop
.izDone
	xor a
	ld [hl], a
	pop de
	inc de
	ret

CalcCheckSum:
;Check Sum (result[1 byte] is complemented)
	ld d, 0
.loop
	ld a, [hli]
	add d
	ld d, a
	dec bc
	ld a, b
	or c
	jr nz, .loop
	ld a, d
	cpl
	ret

CalcIndividualBoxCheckSums:
	ld hl, sBox1 ; sBox7
	ld de, sBank2IndividualBoxChecksums ; sBank3IndividualBoxChecksums
	ld b, NUM_BOXES / 2
.loop
	push bc
	push de
	ld bc, wBoxDataEnd - wBoxDataStart
	call CalcCheckSum
	pop de
	ld [de], a
	inc de
	pop bc
	dec b
	jr nz, .loop
	ret

GetBoxSRAMLocation:
; in: a = box num
; out: b = box SRAM bank, hl = pointer to start of box
	ld hl, BoxSRAMPointerTable
	ld a, [wCurrentBoxNum]
	and BOX_NUM_MASK
	cp NUM_BOXES / 2
	ld b, 2
	jr c, .next
	inc b
	sub NUM_BOXES / 2
.next
	ld e, a
	ld d, 0
	add hl, de
	add hl, de
	ld a, [hli]
	ld h, [hl]
	ld l, a
	ret

BoxSRAMPointerTable:
	dw sBox1 ; sBox7
	dw sBox2 ; sBox8
	dw sBox3 ; sBox9
	dw sBox4 ; sBox10
	dw sBox5 ; sBox11
	dw sBox6 ; sBox12

ChangeBox::
	ld hl, WhenYouChangeBoxText
	call PrintText
	call YesNoChoice
	ld a, [wCurrentMenuItem]
	and a
	ret nz ; return if No was chosen
	ld hl, wCurrentBoxNum
	bit BIT_HAS_CHANGED_BOXES, [hl] ; is it the first time player is changing the box?
	call z, EmptyAllSRAMBoxes ; if so, empty all boxes in SRAM
	call DisplayChangeBoxMenu
	call UpdateSprites
	ld hl, hUILayoutFlags
	set BIT_DOUBLE_SPACED_MENU, [hl]
	call HandleMenuInput
	ld hl, hUILayoutFlags
	res BIT_DOUBLE_SPACED_MENU, [hl]
	bit B_PAD_B, a
	ret nz
	call GetBoxSRAMLocation
	ld e, l
	ld d, h
	ld hl, wBoxDataStart
	call CopyBoxToOrFromSRAM ; copy old box from WRAM to SRAM
	ld a, [wCurrentMenuItem]
	set BIT_HAS_CHANGED_BOXES, a
	ld [wCurrentBoxNum], a
	call GetBoxSRAMLocation
	ld de, wBoxDataStart
	call CopyBoxToOrFromSRAM ; copy new box from SRAM to WRAM
	ld hl, wCurMapTextPtr
	ld de, wChangeBoxSavedMapTextPointer
	ld a, [hli]
	ld [de], a
	inc de
	ld a, [hl]
	ld [de], a
	call RestoreMapTextPointer
	call SaveGameData
	ld hl, wChangeBoxSavedMapTextPointer
	call SetMapTextPointer
	ld a, SFX_SAVE
	call PlaySoundWaitForCurrent
	call WaitForSoundToFinish
	ret

WhenYouChangeBoxText:
	text_far _WhenYouChangeBoxText
	text_end

CopyBoxToOrFromSRAM:
; copy an entire box from hl to de with b as the SRAM bank
	push hl
	ld a, RAMG_SRAM_ENABLE
	ld [rRAMG], a
	ld a, BMODE_ADVANCED
	ld [rBMODE], a
	ld a, b
	ld [rRAMB], a
	ld bc, wBoxDataEnd - wBoxDataStart
	call CopyData
	pop hl

; mark the source box as an empty box
	xor a
	ld [hli], a
	dec a
	ld [hl], a

	ld hl, sBox1 ; sBox7
	ld bc, sBank2AllBoxesChecksum - sBox1
	call CalcCheckSum
	ld [sBank2AllBoxesChecksum], a ; sBank3AllBoxesChecksum
	call CalcIndividualBoxCheckSums
	xor a
	ld [rBMODE], a
	ld [rRAMG], a
	ret

DisplayChangeBoxMenu:
	xor a
	ldh [hAutoBGTransferEnabled], a
	ld a, PAD_A | PAD_B
	ld [wMenuWatchedKeys], a
	ld a, 11
	ld [wMaxMenuItem], a
	ld a, 1
	ld [wTopMenuItemY], a
	ld a, 12
	ld [wTopMenuItemX], a
	xor a
	ld [wMenuWatchMovingOutOfBounds], a
	ld a, [wCurrentBoxNum]
	and BOX_NUM_MASK
	ld [wCurrentMenuItem], a
	ld [wLastMenuItem], a
	hlcoord 0, 0
	ld b, 2
	ld c, 9
	call TextBoxBorder
	ld hl, ChooseABoxText
	call PrintText
	hlcoord 11, 0
	ld b, 12
	ld c, 7
	call TextBoxBorder
	ld hl, hUILayoutFlags
	set BIT_SINGLE_SPACED_LINES, [hl]
	ld de, BoxNames
	hlcoord 13, 1
	call PlaceString
	ld hl, hUILayoutFlags
	res BIT_SINGLE_SPACED_LINES, [hl]
	ld a, [wCurrentBoxNum]
	and BOX_NUM_MASK
	cp 9
	jr c, .singleDigitBoxNum
	sub 9
	hlcoord 8, 2
	ld [hl], '1'
	add '0'
	jr .next
.singleDigitBoxNum
	add '1'
.next
	ldcoord_a 9, 2
	hlcoord 1, 2
	ld de, BoxNoText
	call PlaceString
	call GetMonCountsForAllBoxes
	hlcoord 18, 1
	ld de, wBoxMonCounts
	ld bc, SCREEN_WIDTH
	ld a, NUM_BOXES
.loop
	push af
	ld a, [de]
	and a ; is the box empty?
	jr z, .skipPlacingPokeball
	ld [hl], $78 ; place pokeball tile next to box name if box not empty
.skipPlacingPokeball
	add hl, bc
	inc de
	pop af
	dec a
	jr nz, .loop
	ld a, 1
	ldh [hAutoBGTransferEnabled], a
	ret

ChooseABoxText:
	text_far _ChooseABoxText
	text_end

BoxNames:
	db   "BOX 1"
	next "BOX 2"
	next "BOX 3"
	next "BOX 4"
	next "BOX 5"
	next "BOX 6"
	next "BOX 7"
	next "BOX 8"
	next "BOX 9"
	next "BOX10"
	next "BOX11"
	next "BOX12@"

BoxNoText:
	db "BOX No.@"

EmptyAllSRAMBoxes:
; marks all boxes in SRAM as empty (initialisation for the first time the
; player changes the box)
	ld a, RAMG_SRAM_ENABLE
	ld [rRAMG], a
	ld a, BMODE_ADVANCED
	ld [rBMODE], a
	ld a, BANK("Saved Boxes 1")
	ld [rRAMB], a
	call EmptySRAMBoxesInBank
	ld a, BANK("Saved Boxes 2")
	ld [rRAMB], a
	call EmptySRAMBoxesInBank
	xor a
	ld [rBMODE], a
	ld [rRAMG], a
	ret

EmptySRAMBoxesInBank:
; marks every box in the current SRAM bank as empty
	ld hl, sBox1 ; sBox7
	call EmptySRAMBox
	ld hl, sBox2 ; sBox8
	call EmptySRAMBox
	ld hl, sBox3 ; sBox9
	call EmptySRAMBox
	ld hl, sBox4 ; sBox10
	call EmptySRAMBox
	ld hl, sBox5 ; sBox11
	call EmptySRAMBox
	ld hl, sBox6 ; sBox12
	call EmptySRAMBox
	ld hl, sBox1 ; sBox7
	ld bc, sBank2AllBoxesChecksum - sBox1
	call CalcCheckSum
	ld [sBank2AllBoxesChecksum], a ; sBank3AllBoxesChecksum
	call CalcIndividualBoxCheckSums
	ret

EmptySRAMBox:
	xor a
	ld [hli], a
	dec a
	ld [hl], a
	ret

GetMonCountsForAllBoxes:
	ld hl, wBoxMonCounts
	push hl
	ld a, RAMG_SRAM_ENABLE
	ld [rRAMG], a
	ld a, BMODE_ADVANCED
	ld [rBMODE], a
	ld a, BANK("Saved Boxes 1")
	ld [rRAMB], a
	call GetMonCountsForBoxesInBank
	ld a, BANK("Saved Boxes 2")
	ld [rRAMB], a
	call GetMonCountsForBoxesInBank
	xor a
	ld [rBMODE], a
	ld [rRAMG], a
	pop hl

; copy the count for the current box from WRAM
	ld a, [wCurrentBoxNum]
	and BOX_NUM_MASK
	ld c, a
	ld b, 0
	add hl, bc
	ld a, [wBoxCount]
	ld [hl], a

	ret

GetMonCountsForBoxesInBank:
	ld a, [sBox1] ; sBox7
	ld [hli], a
	ld a, [sBox2] ; sBox8
	ld [hli], a
	ld a, [sBox3] ; sBox9
	ld [hli], a
	ld a, [sBox4] ; sBox10
	ld [hli], a
	ld a, [sBox5] ; sBox11
	ld [hli], a
	ld a, [sBox6] ; sBox12
	ld [hli], a
	ret

; check if we're trying to save over a different playthrough
; return result in zero flag
; z set: a valid save file was found, and saved PlayerID is different from wPlayerID
CheckPreviousSaveFile:
	ld a, RAMG_SRAM_ENABLE
	ld [rRAMG], a
	ld a, BMODE_ADVANCED
	ld [rBMODE], a
	ASSERT BANK("Save Data") == BMODE_ADVANCED
	ld [rRAMB], a
	ld a, [sPlayerName]
	and a
	jr z, .next
	ld hl, sGameData
	ld bc, sGameDataEnd - sGameData
	call CalcCheckSum
	ld c, a
	ld a, [sMainDataCheckSum]
	cp c
	jr nz, .next ; return z set if save data is corrupted
	ld hl, sMainData + (wPlayerID - wMainDataStart) ; player ID
	ld a, [hli]
	ld h, [hl]
	ld l, a
	ld a, [wPlayerID]
	cp l
	jr nz, .next
	ld a, [wPlayerID + 1]
	cp h
.next
	ld a, BMODE_SIMPLE
	ld [rBMODE], a
	ASSERT RAMG_SRAM_DISABLE == BMODE_SIMPLE
	ld [rRAMG], a
	ret

SaveHallOfFameTeams:
	ld a, [wNumHoFTeams]
	dec a
	cp HOF_TEAM_CAPACITY
	jr nc, .shiftHOFTeams
	ld hl, sHallOfFame
	ld bc, HOF_TEAM
	call AddNTimes
	ld e, l
	ld d, h
	ld hl, wHallOfFame
	ld bc, HOF_TEAM
	jr HallOfFame_Copy

.shiftHOFTeams
; if the space designated for HOF teams is full, then shift all HOF teams to the next slot, making space for the new HOF team
; this deletes the last HOF team though
	ld hl, sHallOfFame + HOF_TEAM
	ld de, sHallOfFame
	ld bc, HOF_TEAM * (HOF_TEAM_CAPACITY - 1)
	call HallOfFame_Copy
	ld hl, wHallOfFame
	ld de, sHallOfFame + HOF_TEAM * (HOF_TEAM_CAPACITY - 1)
	ld bc, HOF_TEAM
	jr HallOfFame_Copy

LoadHallOfFameTeams:
	ld hl, sHallOfFame
	ld bc, HOF_TEAM
	ld a, [wHoFTeamIndex]
	call AddNTimes
	ld de, wHallOfFame
	ld bc, HOF_TEAM
	; fallthrough

HallOfFame_Copy:
	ld a, RAMG_SRAM_ENABLE
	ld [rRAMG], a
	ld a, BMODE_ADVANCED
	ld [rBMODE], a
	xor a
	ld [rRAMB], a
	call CopyData
	xor a
	ld [rBMODE], a
	ld [rRAMG], a
	ret

; Fill SRAM with $ff, erasing save data. Used by DoClearSaveDialogue
ClearAllSRAMBanks:
	ld a, RAMG_SRAM_ENABLE
	ld [rRAMG], a
	ld a, BMODE_ADVANCED
	ld [rBMODE], a
	xor a
	call .PadSRAM_FF
	ld a, 1
	call .PadSRAM_FF
	ld a, 2
	call .PadSRAM_FF
	ld a, 3
	call .PadSRAM_FF
	xor a
	ld [rBMODE], a
	ld [rRAMG], a
	ret

.PadSRAM_FF
	ld [rRAMB], a
	ld hl, STARTOF(SRAM)
	ld bc, SIZEOF(SRAM)
	ld a, $ff
	jp FillMemory
