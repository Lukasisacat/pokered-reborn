SECTION "Trainer Gear", ROMX

DEF TG_TILE_BLANK    EQU $7f
DEF TG_TILE_MAP      EQU $10
DEF TG_TILE_RADIO    EQU $14
DEF TG_TILE_PHONE    EQU $18

DEF TG_CARD_CLOCK    EQU 0
DEF TG_CARD_MAP      EQU 1
DEF TG_CARD_PHONE    EQU 2
DEF TG_CARD_RADIO    EQU 3
DEF TG_NUM_CARDS     EQU 4
DEF TG_NUM_STATIONS  EQU 8
DEF TG_PHONE_CONTACTS EQU 4

; Temporary state bytes saved and restored around the overworld map buffer.
DEF wTGCard          EQU $c6e8
DEF wTGRadioStation  EQU $c6e9
DEF wTGPhoneCursor   EQU $c6ea
DEF wTGClockDay      EQU $c6eb
DEF wTGClockHour     EQU $c6ec
DEF wTGClockMin      EQU $c6ed
DEF wTGClockSec      EQU $c6ee

SetClockPrompt::
	xor a
	ld [wTGClockDay], a
	ld a, 12
	ld [wTGClockHour], a
	xor a
	ld [wTGClockMin], a
.loop
	hlcoord 1, 13
	ld b, 3
	ld c, 18
	call TextBoxBorder
	hlcoord 2, 14
	ld de, .PromptLine1
	call PlaceString
	ld a, [wTGClockDay]
	add a
	add a
	ld e, a
	ld d, 0
	ld hl, .DayNames
	add hl, de
	ld d, h
	ld e, l
	hlcoord 2, 15
	call PlaceString
	hlcoord 7, 15
	ld de, wTGClockHour
	lb bc, LEADING_ZEROES | 1, 2
	call PrintNumber
	hlcoord 9, 15
	ld [hl], ":"
	hlcoord 10, 15
	ld de, wTGClockMin
	lb bc, LEADING_ZEROES | 1, 2
	call PrintNumber
	call DelayFrame
	call JoypadLowSensitivity
	ldh a, [hJoy5]
	bit B_PAD_A, a
	jp nz, .confirm
	bit B_PAD_UP, a
	jp nz, .hour_up
	bit B_PAD_DOWN, a
	jp nz, .hour_down
	bit B_PAD_RIGHT, a
	jp nz, .min_up
	bit B_PAD_LEFT, a
	jp nz, .min_down
	bit B_PAD_SELECT, a
	jp nz, .day_up
	jp .loop
.day_up
	ld a, [wTGClockDay]
	inc a
	cp 7
	jr c, .save_day
	xor a
.save_day
	ld [wTGClockDay], a
	jp .loop
.hour_up
	ld a, [wTGClockHour]
	inc a
	cp 24
	jr c, .save_hour
	xor a
.save_hour
	ld [wTGClockHour], a
	jp .loop
.hour_down
	ld a, [wTGClockHour]
	and a
	jr nz, .dec_hour
	ld a, 24
.dec_hour
	dec a
	ld [wTGClockHour], a
	jp .loop
.min_up
	ld a, [wTGClockMin]
	inc a
	cp 60
	jr c, .save_min
	xor a
.save_min
	ld [wTGClockMin], a
	jp .loop
.min_down
	ld a, [wTGClockMin]
	and a
	jr nz, .dec_min
	ld a, 60
.dec_min
	dec a
	ld [wTGClockMin], a
	jp .loop
.confirm
	call WriteMBC3Clock
	ld a, SFX_GET_ITEM_1
	call PlaySound
	ret

.PromptLine1:
	db "UD:Hr LR:Mn S:D@"
.DayNames:
	db "SUN@"
	db "MON@"
	db "TUE@"
	db "WED@"
	db "THU@"
	db "FRI@"
	db "SAT@"

WriteMBC3Clock:
	ld a, RAMG_SRAM_ENABLE
	ld [$0000], a
	ld a, $0c
	ld [$4000], a
	ld a, $40
	ld [$a000], a
	ld a, $08
	ld [$4000], a
	xor a
	ld [$a000], a
	ld a, $09
	ld [$4000], a
	ld a, [wTGClockMin]
	ld [$a000], a
	ld a, $0a
	ld [$4000], a
	ld a, [wTGClockHour]
	ld [$a000], a
	ld a, $0b
	ld [$4000], a
	ld a, [wTGClockDay]
	ld [$a000], a
	ld a, $0c
	ld [$4000], a
	xor a
	ld [$a000], a
	ld [$0000], a
	ret

ReadMBC3Clock:
	ld a, RAMG_SRAM_ENABLE
	ld [$0000], a
	xor a
	ld [$6000], a
	ld a, 1
	ld [$6000], a
	xor a
	ld [$6000], a
	ld a, $01
	ld [$6000], a
	ld a, $08
	ld [$4000], a
	ld a, [$a000]
	and $3f
	ld [wTGClockSec], a
	ld a, $09
	ld [$4000], a
	ld a, [$a000]
	and $3f
	ld [wTGClockMin], a
	ld a, $0a
	ld [$4000], a
	ld a, [$a000]
	and $1f
	ld [wTGClockHour], a
	ld a, $0b
	ld [$4000], a
	ld a, [$a000]
	and $07
	ld [wTGClockDay], a
	xor a
	ld [$0000], a
	ret

OpenTrainerGear::
	ld hl, wOverworldMap + 6
	ld b, 7
.saveMapScratch
	ld a, [hld]
	push af
	dec b
	jr nz, .saveMapScratch
	call ClearScreen
	call ClearSprites
	call UpdateSprites
	call LoadTrainerGearGFX
	xor a
	ld [wTGCard], a
	ld [wTGRadioStation], a
	ld [wTGPhoneCursor], a
	call DrawTrainerGearHeader
	call DrawCurrentTrainerGearCard
.loop
	call ReadMBC3Clock
	call DrawTrainerGearClock
	call DelayFrame
	call JoypadLowSensitivity
	ldh a, [hJoy5]
	bit B_PAD_B, a
	jp nz, .exit
	bit B_PAD_LEFT, a
	jp nz, .prev_card
	bit B_PAD_RIGHT, a
	jp nz, .next_card
	bit B_PAD_A, a
	jp nz, .press_a
	bit B_PAD_UP, a
	jp nz, .press_up
	bit B_PAD_DOWN, a
	jp nz, .press_down
	jp .loop
.prev_card
	ld a, [wTGCard]
	and a
	jr nz, .dec_card
	ld a, TG_NUM_CARDS
.dec_card
	dec a
	ld [wTGCard], a
	ld a, SFX_SWITCH
	call PlaySound
	call DrawTrainerGearHeader
	call DrawCurrentTrainerGearCard
	jp .loop
.next_card
	ld a, [wTGCard]
	inc a
	cp TG_NUM_CARDS
	jr c, .save_card
	xor a
.save_card
	ld [wTGCard], a
	ld a, SFX_SWITCH
	call PlaySound
	call DrawTrainerGearHeader
	call DrawCurrentTrainerGearCard
	jp .loop
.press_up
	ld a, [wTGCard]
	cp TG_CARD_PHONE
	jp nz, .loop
	ld a, [wTGPhoneCursor]
	and a
	jp z, .loop
	dec a
	ld [wTGPhoneCursor], a
	ld a, SFX_SWITCH
	call PlaySound
	call DrawCurrentTrainerGearCard
	jp .loop
.press_down
	ld a, [wTGCard]
	cp TG_CARD_PHONE
	jp nz, .loop
	ld a, [wTGPhoneCursor]
	cp TG_PHONE_CONTACTS - 1
	jp nc, .loop
	inc a
	ld [wTGPhoneCursor], a
	ld a, SFX_SWITCH
	call PlaySound
	call DrawCurrentTrainerGearCard
	jp .loop
.press_a
	ld a, [wTGCard]
	cp TG_CARD_MAP
	jr z, .open_map
	cp TG_CARD_PHONE
	jr z, .make_call
	cp TG_CARD_RADIO
	jr z, .tune_radio
	; CLOCK card
	call SetClockPrompt
	SetEvent EVENT_SET_CLOCK
	call ClearScreen
	call LoadTrainerGearGFX
	call DrawTrainerGearHeader
	call DrawCurrentTrainerGearCard
	jp .loop
.make_call
	call MakePhoneCall
	call ClearScreen
	call LoadTrainerGearGFX
	call DrawTrainerGearHeader
	call DrawCurrentTrainerGearCard
	jp .loop
.open_map
	farcall DisplayTownMap
	call ClearScreen
	call LoadTrainerGearGFX
	call LoadFontTilePatterns
	call DrawTrainerGearHeader
	call DrawCurrentTrainerGearCard
	jp .loop
.tune_radio
	CheckEvent EVENT_GOT_RADIO_CARD
	jr z, .no_radio_card
	ld a, [wTGRadioStation]
	inc a
	cp TG_NUM_STATIONS
	jr c, .save_station
	xor a
.save_station
	ld [wTGRadioStation], a
	ld a, SFX_SWITCH
	call PlaySound
	call DrawCurrentTrainerGearCard
	call PlayCurrentRadioStation
	jp .loop
.no_radio_card
	ld a, SFX_DENIED
	call PlaySound
	hlcoord 2, 14
	ld de, .NeedCardText
	call PlaceString
	jp .loop
.exit
	call LoadFontTilePatterns
	call LoadScreenTilesFromBuffer2
	call LoadTextBoxTilePatterns
	call UpdateSprites
	ld a, [wMapMusicSoundID]
	call PlayMusic
	ld hl, wOverworldMap
	ld b, 7
.restoreMapScratch
	pop af
	ld [hli], a
	dec b
	jr nz, .restoreMapScratch
	ret

.NeedCardText:
	db "NEED RADIO CARD!@"

LoadTrainerGearGFX:
	ld de, TrainerGearGFX
	ld hl, vChars2
	lb bc, BANK(TrainerGearGFX), $20
	call CopyVideoData
	call LoadFontTilePatterns
	ret

DrawTrainerGearHeader:
	hlcoord 0, 0
	ld b, 2
	ld c, 18
	call TextBoxBorder
	hlcoord 1, 1
	ld de, .TabNames
	call PlaceString
	ld a, [wTGCard]
	cp TG_CARD_MAP
	jr z, .mark_map
	cp TG_CARD_PHONE
	jr z, .mark_phone
	cp TG_CARD_RADIO
	jr z, .mark_radio
	hlcoord 1, 1
	ld [hl], "▶"
	ret
.mark_map
	hlcoord 5, 1
	ld [hl], "▶"
	ret
.mark_phone
	hlcoord 9, 1
	ld [hl], "▶"
	ret
.mark_radio
	hlcoord 13, 1
	ld [hl], "▶"
	ret

.TabNames:
	db " CLK MAP PHN RDO@"

DrawTrainerGearClock:
	CheckEvent EVENT_SET_CLOCK
	jr nz, .has_clock
	hlcoord 8, 2
	ld de, .UnsetText
	jp PlaceString
.has_clock
	ld a, [wTGClockDay]
	and 7
	cp 7
	jr c, .dayOk
	xor a
.dayOk
	add a
	add a
	ld e, a
	ld d, 0
	ld hl, SetClockPrompt.DayNames
	add hl, de
	ld d, h
	ld e, l
	hlcoord 8, 2
	call PlaceString
	hlcoord 12, 2
	ld de, wTGClockHour
	lb bc, LEADING_ZEROES | 1, 2
	call PrintNumber
	hlcoord 14, 2
	ld [hl], ":"
	hlcoord 15, 2
	ld de, wTGClockMin
	lb bc, LEADING_ZEROES | 1, 2
	call PrintNumber
	hlcoord 17, 2
	ld [hl], ":"
	hlcoord 18, 2
	ld de, wTGClockSec
	lb bc, LEADING_ZEROES | 1, 2
	jp PrintNumber

.UnsetText:
	db "--:--:--@"

DrawCurrentTrainerGearCard:
	hlcoord 0, 4
	ld bc, SCREEN_WIDTH * 14
	ld a, " "
	call FillMemory
	ld a, [wTGCard]
	cp TG_CARD_MAP
	jr z, .draw_map
	cp TG_CARD_PHONE
	jp z, DrawPhoneCard
	cp TG_CARD_RADIO
	jr z, .draw_radio
	jp DrawClockCard

.draw_map
	hlcoord 1, 4
	ld b, 12
	ld c, 16
	call TextBoxBorder
	hlcoord 3, 7
	ld de, .MapDesc1
	call PlaceString
	hlcoord 3, 9
	ld de, .MapDesc2
	call PlaceString
	hlcoord 3, 12
	ld de, .MapDesc3
	call PlaceString
.MapDesc1:
	db "TWO-REGION MAP@"
.MapDesc2:
	db "A: OPEN MAP@"
.MapDesc3:
	db "SEL: REGION@"

.draw_clock
	; fallthrough target from DrawCurrentTrainerGearCard? not used
	ret

.draw_radio
	hlcoord 1, 4
	ld b, 12
	ld c, 16
	call TextBoxBorder
	hlcoord 2, 6
	ld de, .RadioHeader
	call PlaceString
	hlcoord 2, 14
	ld de, .RadioHint
	call PlaceString
	CheckEvent EVENT_GOT_RADIO_CARD
	jr nz, .show_station
	hlcoord 2, 9
	ld de, .NoCardMsg
	jp PlaceString
.show_station
	ld a, [wTGRadioStation]
	and a
	jr z, .st_ready
	cp TG_NUM_STATIONS
	jr c, .st_ready
	xor a
.st_ready
	ld e, a
	ld d, 0
	ld hl, .StationNames
	add hl, de
	add hl, de
	ld a, [hli]
	ld d, [hl]
	ld e, a
	hlcoord 2, 9
	jp PlaceString
.RadioHeader:
	db "POKéGEAR RADIO@"
.RadioHint:
	db "A: TUNE!@"
.NoCardMsg:
	db "NEED RADIO CARD@"
.StationNames:
	dw .St0
	dw .St1
	dw .St2
	dw .St3
	dw .St4
	dw .St5
	dw .St6
	dw .St7
.St0: db "POKéMON MUSIC@"
.St1: db "POKéMON TALK@"
.St2: db "UNOWN SIGNAL@"
.St3: db "LUCKY CHANNEL@"
.St4: db "PLACES PEOPLE@"
.St5: db "LET US ALL SING@"
.St6: db "ROCKET RADIO@"
.St7: db "POKé FLUTE@"

DrawClockCard:
	hlcoord 1, 4
	ld b, 12
	ld c, 16
	call TextBoxBorder
	hlcoord 3, 6
	ld de, .ClockTitle
	call PlaceString
	hlcoord 3, 12
	ld de, .ClockHint
	call PlaceString
	hlcoord 3, 13
	ld de, .ClockHint2
	call PlaceString
	CheckEvent EVENT_SET_CLOCK
	jr nz, .clock_set
	hlcoord 3, 9
	ld de, .NotSet
	call PlaceString
	ret
.clock_set
	hlcoord 3, 8
	ld de, .DayPrefix
	call PlaceString
	ld a, [wTGClockDay]
	and 7
	cp 7
	jr c, .dayOk
	xor a
.dayOk
	add a
	add a
	ld e, a
	ld d, 0
	ld hl, SetClockPrompt.DayNames
	add hl, de
	ld d, h
	ld e, l
	hlcoord 8, 8
	call PlaceString
	hlcoord 3, 10
	ld de, .TimePrefix
	call PlaceString
	hlcoord 9, 10
	ld de, wTGClockHour
	lb bc, LEADING_ZEROES | 1, 2
	call PrintNumber
	hlcoord 11, 10
	ld [hl], ":"
	hlcoord 12, 10
	ld de, wTGClockMin
	lb bc, LEADING_ZEROES | 1, 2
	call PrintNumber
	hlcoord 14, 10
	ld [hl], ":"
	hlcoord 15, 10
	ld de, wTGClockSec
	lb bc, LEADING_ZEROES | 1, 2
	jp PrintNumber
.ClockTitle:
	db "POKéGEAR CLOCK@"
.DayPrefix:
	db "DAY: @"
.TimePrefix:
	db "TIME: @"
.NotSet:
	db "--:--:--@"
.ClockHint:
	db "A: SET CLOCK@"
.ClockHint2:
	db "L/R: CARD@"

DrawPhoneCard:
	hlcoord 1, 4
	ld b, 12
	ld c, 16
	call TextBoxBorder
	hlcoord 3, 6
	ld de, .Contact0
	call PlaceString
	hlcoord 3, 8
	ld de, .Contact1
	call PlaceString
	hlcoord 3, 10
	ld de, .Contact2
	call PlaceString
	hlcoord 3, 12
	ld de, .Contact3
	call PlaceString
	hlcoord 2, 14
	ld de, .PhoneHint
	call PlaceString
	hlcoord 2, 6
	ld a, [wTGPhoneCursor]
	and a
	jr z, .place_cur
	ld de, SCREEN_WIDTH * 2
.cur_loop
	add hl, de
	dec a
	jr nz, .cur_loop
.place_cur
	ld [hl], "▶"
	ret

.Contact0: db "MOM@"
.Contact1: db "PROF. OAK@"
.Contact2: db "BILL@"
.Contact3: db "COPYCAT@"
.PhoneHint: db "A: CALL  B: BACK@"

PlayCurrentRadioStation:
	ld a, [wTGRadioStation]
	and a
	jr z, .s0
	cp 1
	jr z, .s1
	cp 2
	jr z, .s2
	cp 3
	jr z, .s3
	cp 4
	jr z, .s4
	cp 5
	jr z, .s5
	cp 6
	jr z, .s6
	ld a, MUSIC_POKEMON_TOWER
	jp PlayMusic
.s0
	ld a, MUSIC_CITIES1
	jp PlayMusic
.s1
	ld a, MUSIC_OAKS_LAB
	jp PlayMusic
.s2
	ld a, MUSIC_DUNGEON2
	jp PlayMusic
.s3
	ld a, MUSIC_GAME_CORNER
	jp PlayMusic
.s4
	ld a, MUSIC_ROUTES1
	jp PlayMusic
.s5
	ld a, MUSIC_JIGGLYPUFF_SONG
	jp PlayMusic
.s6
	ld a, MUSIC_MEET_EVIL_TRAINER
	jp PlayMusic

MakePhoneCall:
	ld a, [wMapMusicSoundID]
	call PlayMusic
	ld a, SFX_TELEPORT_EXIT_1
	call PlaySound
	call WaitForSoundToFinish
	ld a, [wTGPhoneCursor]
	and a
	jr z, .call_mom
	cp 1
	jr z, .call_oak
	cp 2
	jr z, .call_bill
	ld hl, .CopycatCallText
	jp PrintText
.call_mom
	ld hl, .MomCallText
	jp PrintText
.call_oak
	ld hl, wPokedexOwned
	ld b, wPokedexOwnedEnd - wPokedexOwned
	call CountSetBits
	ld a, [wNumSetBits]
	ld [wTempCoins1], a
	ld hl, .OakCallText
	jp PrintText
.call_bill
	ld a, [wBoxCount]
	ld [wTempCoins1], a
	ld hl, .BillCallText
	jp PrintText

.MomCallText:
	text "MOM: Hello?"
	line "Oh, <PLAYER>!"
	para "Come visit when"
	line "you can!"
	done

.OakCallText:
	text "OAK: <PLAYER>!"
	line "You have caught"
	cont "@"
	text_decimal wTempCoins1, 1, 3
	text " kinds"
	line "of POKéMON!"
	done

.BillCallText:
	text "BILL: Hi!"
	line "Your PC BOX"
	cont "holds @"
	text_decimal wTempCoins1, 1, 2
	text " POKéMON!"
	done

.CopycatCallText:
	text "COPYCAT: Hi!"
	line "I love POKéMON!"
	para "Call me again!"
	done

TrainerGearGFX:
	INCBIN "gfx/trainer_gear/trainer_gear.2bpp"
RadioGFX:
	INCBIN "gfx/trainer_gear/radio.2bpp"
