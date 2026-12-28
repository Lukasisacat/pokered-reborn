#!/usr/bin/env bash
set -e

cd /c/Users/jogi1/Downloads/pokered-crysaudio-master/pokered-crysaudio-master

mkdir -p engine/trainer_gear gfx/trainer_gear
cp ../pokegold-spaceworld-master/gfx/trainer_gear/trainer_gear.png gfx/trainer_gear/trainer_gear.png
cp ../pokegold-spaceworld-master/gfx/trainer_gear/radio.png gfx/trainer_gear/radio.png
cp ../pokegold-spaceworld-master/gfx/trainer_gear/trainer_gear.tilemap gfx/trainer_gear/trainer_gear.tilemap
cp ../pokegold-spaceworld-master/gfx/tilesets/radio_tower.png gfx/tilesets/radio_tower.png
cp ../pokegold-spaceworld-master/data/tilesets/radio_tower_metatiles.bin gfx/blocksets/radio_tower.bst
cp ../pokegold-spaceworld-master/data/tilesets/radio_tower_collision.asm data/tilesets/radio_tower_collision.asm
cp ../pokegold-spaceworld-master/maps/WestRadioTower1F.blk maps/CopycatsHouse1F.blk
cp ../pokegold-spaceworld-master/maps/WestRadioTower2F.blk maps/CopycatsHouse2F.blk

awk '
  /^tilecoll / {
    gsub(/^tilecoll[ \t]+/, "")
    n = split($0, parts, /[ \t]*,[ \t]*/)
    for (i = 1; i <= n; i++) {
      gsub(/^[ \t]+|[ \t]+$/, "", parts[i])
      if (parts[i] == "FLOOR") {
        print "\tdb $01"
      }
    }
    next
  }
  { print }
' data/tilesets/radio_tower_collision.asm > data/tilesets/radio_tower_collision.asm.tmp
mv data/tilesets/radio_tower_collision.asm.tmp data/tilesets/radio_tower_collision.asm

if [ -f ../pokegold-master/audio/music/ruinsofalphradio.asm ] && [ ! -f crysaudio/music/gsc_ruinsofalphradio.asm ]; then
  sed 's/\bMusic_RuinsOfAlphRadio/GSC_Music_RuinsOfAlphRadio/g' ../pokegold-master/audio/music/ruinsofalphradio.asm > crysaudio/music/gsc_ruinsofalphradio.asm
  printf '\nSECTION "GSC ruinsofalphradio.asm", ROMX\nINCLUDE "crysaudio/music/gsc_ruinsofalphradio.asm"\n' >> audio.asm
fi

grep -v 'ruinsofalphoutside\.asm' audio.asm | awk '
  /^SECTION / {
    if (seen_sec[$0]++) { skip=1; next }
    else { skip=0 }
  }
  !skip
' > audio.asm.tmp
mv audio.asm.tmp audio.asm

if ! grep -q 'EVENT_SET_CLOCK' constants/event_constants.asm; then
  sed -i '/DEF NUM_EVENTS EQU const_value/i \
\tconst EVENT_SET_CLOCK\n\tconst EVENT_GOT_RADIO_CARD' constants/event_constants.asm
fi

if ! grep -q 'RADIO_TOWER' constants/tileset_constants.asm; then
  sed -i '/DEF NUM_TILESETS EQU const_value/i \
\tconst RADIO_TOWER  ; 24' constants/tileset_constants.asm
fi

if ! grep -q 'tileset RadioTower' data/tilesets/tileset_headers.asm; then
  sed -i '/assert_table_length NUM_TILESETS/i \
\ttileset RadioTower,  $18,$19, -1,  -1, TILEANIM_NONE' data/tilesets/tileset_headers.asm
fi

if ! grep -q 'SECTION "Radio Tower Tileset"' gfx/tilesets.asm; then
  cat << 'EOF' >> gfx/tilesets.asm

SECTION "Radio Tower Tileset", ROMX

RadioTower_GFX::    INCBIN "gfx/tilesets/radio_tower.2bpp"
RadioTower_Block::  INCBIN "gfx/blocksets/radio_tower.bst"
EOF
fi

if ! grep -q 'RadioTower_Coll::' data/tilesets/collision_tile_ids.asm; then
  cat << 'EOF' >> data/tilesets/collision_tile_ids.asm

RadioTower_Coll::
INCLUDE "data/tilesets/radio_tower_collision.asm"
EOF
fi

if ! grep -q '"Trainer Gear"' layout.link; then
  cat << 'EOF' >> layout.link
ROMX $2D
	"Trainer Gear"
EOF
fi

if ! grep -q '"Radio Tower Tileset"' layout.link; then
  cat << 'EOF' >> layout.link
ROMX $2E
	"Radio Tower Tileset"
EOF
fi

cat << 'EOF' > data/maps/headers/CopycatsHouse1F.asm
	map_header CopycatsHouse1F, COPYCATS_HOUSE_1F, RADIO_TOWER, 0
	end_map_header
EOF

cat << 'EOF' > data/maps/headers/CopycatsHouse2F.asm
	map_header CopycatsHouse2F, COPYCATS_HOUSE_2F, RADIO_TOWER, 0
	end_map_header
EOF

sed -i 's/db MUSIC_CITIES1, 0 ; COPYCATS_HOUSE_1F/db MUSIC_OAKS_LAB, 0 ; COPYCATS_HOUSE_1F/' data/maps/songs.asm
sed -i 's/db MUSIC_CITIES1, 0 ; COPYCATS_HOUSE_2F/db MUSIC_OAKS_LAB, 0 ; COPYCATS_HOUSE_2F/' data/maps/songs.asm

cat << 'EOF' > data/maps/objects/CopycatsHouse1F.asm
	object_const_def
	const_export COPYCATSHOUSE1F_MIDDLE_AGED_WOMAN
	const_export COPYCATSHOUSE1F_MIDDLE_AGED_MAN
	const_export COPYCATSHOUSE1F_CHANSEY

CopycatsHouse1F_Object:
	db $0f ; border block

	def_warp_events
	warp_event  2,  7, LAST_MAP, 1
	warp_event  3,  7, LAST_MAP, 1
	warp_event  7,  0, COPYCATS_HOUSE_2F, 1

	def_bg_events

	def_object_events
	object_event  2,  5, SPRITE_MIDDLE_AGED_WOMAN, STAY, RIGHT, TEXT_COPYCATSHOUSE1F_MIDDLE_AGED_WOMAN
	object_event  6,  6, SPRITE_LINK_RECEPTIONIST, STAY, UP, TEXT_COPYCATSHOUSE1F_MIDDLE_AGED_MAN
	object_event  3,  3, SPRITE_SUPER_NERD, WALK, LEFT_RIGHT, TEXT_COPYCATSHOUSE1F_CHANSEY

	def_warps_to COPYCATS_HOUSE_1F
EOF

cat << 'EOF' > scripts/CopycatsHouse1F.asm
CopycatsHouse1F_Script:
	jp EnableAutoTextBoxDrawing

CopycatsHouse1F_TextPointers:
	def_text_pointers
	dw_const CopycatsHouse1FMiddleAgedWomanText, TEXT_COPYCATSHOUSE1F_MIDDLE_AGED_WOMAN
	dw_const CopycatsHouse1FMiddleAgedManText,   TEXT_COPYCATSHOUSE1F_MIDDLE_AGED_MAN
	dw_const CopycatsHouse1FChanseyText,         TEXT_COPYCATSHOUSE1F_CHANSEY

CopycatsHouse1FMiddleAgedWomanText:
	text_far _CopycatsHouse1FMiddleAgedWomanText
	text_end

CopycatsHouse1FMiddleAgedManText:
	text_asm
	CheckEvent EVENT_GOT_RADIO_CARD
	jr nz, .already_got
	ld hl, .GiveRadioCardText
	call PrintText
	SetEvent EVENT_GOT_RADIO_CARD
	jr .done
.already_got
	ld hl, .AlreadyGotRadioCardText
	call PrintText
.done
	jp TextScriptEnd

.GiveRadioCardText:
	text_far _SaffronRadioTowerGiveCardText
	sound_get_key_item
	text_far _SaffronRadioTowerCardExplainText
	text_end

.AlreadyGotRadioCardText:
	text_far _CopycatsHouse1FMiddleAgedManText
	text_end

CopycatsHouse1FChanseyText:
	text_far _CopycatsHouse1FChanseyText
	text_end
EOF

cat << 'EOF' > text/CopycatsHouse1F.asm
_CopycatsHouse1FMiddleAgedWomanText::
	text "Unbelievable! They"
	line "had no right to"
	cont "force-build this"
	cont "RADIO TOWER right"
	cont "over my house!"

	para "My daughter had to"
	line "move all the way"
	cont "to the #MON"
	cont "FAN CLUB!"
	done

_SaffronRadioTowerGiveCardText::
	text "Welcome to the"
	line "SAFFRON RADIO"
	cont "TOWER!"

	para "Here, take a free"
	line "RADIO CARD for"
	cont "your POKéGEAR!@"
	text_end

_SaffronRadioTowerCardExplainText::
	text "<PLAYER>'s POKéGEAR"
	line "can now tune in to"
	cont "KANTO RADIO!"
	done

_CopycatsHouse1FMiddleAgedManText::
	text "Tune your POKéGEAR"
	line "RADIO with the A"
	cont "Button anywhere in"
	cont "KANTO!"
	done

_CopycatsHouse1FChanseyText::
	text "We're broadcasting"
	line "live across KANTO"
	cont "24 hours a day!"
	done
EOF

cat << 'EOF' > data/maps/objects/CopycatsHouse2F.asm
	object_const_def
	const_export COPYCATSHOUSE2F_COPYCAT
	const_export COPYCATSHOUSE2F_DODUO

CopycatsHouse2F_Object:
	db $0f ; border block

	def_warp_events
	warp_event  7,  0, COPYCATS_HOUSE_1F, 3

	def_bg_events

	def_object_events
	object_event  3,  4, SPRITE_ROCKER, STAY, DOWN, TEXT_COPYCATSHOUSE2F_COPYCAT
	object_event  6,  3, SPRITE_SCIENTIST, STAY, LEFT, TEXT_COPYCATSHOUSE2F_DODUO

	def_warps_to COPYCATS_HOUSE_2F
EOF

cat << 'EOF' > scripts/CopycatsHouse2F.asm
CopycatsHouse2F_Script:
	jp EnableAutoTextBoxDrawing

CopycatsHouse2F_TextPointers:
	def_text_pointers
	dw_const CopycatsHouse2FCopycatText, TEXT_COPYCATSHOUSE2F_COPYCAT
	dw_const CopycatsHouse2FDoduoText,   TEXT_COPYCATSHOUSE2F_DODUO

CopycatsHouse2FCopycatText:
	text_far _CopycatsHouse2FCopycatDoYouLikePokemonText
	text_end

CopycatsHouse2FDoduoText:
	text_far _CopycatsHouse2FDoduoText
	text_end
EOF

cat << 'EOF' > text/CopycatsHouse2F.asm
_CopycatsHouse2FCopycatDoYouLikePokemonText::
	text "DJ BEN: You're"
	line "tuned to #MON"
	cont "MUSIC RADIO!"

	para "Check out our new"
	line "JOHTO-style sound"
	cont "arrangements!"
	done

_CopycatsHouse2FDoduoText::
	text "PRODUCER: Sorry"
	line "about the noisy"
	cont "construction!"

	para "We needed a tall"
	line "signal in SAFFRON"
	cont "for clear radio!"
	done
EOF

cat << 'EOF' > data/maps/objects/PokemonFanClub.asm
	object_const_def
	const_export POKEMONFANCLUB_PIKACHU_FAN
	const_export POKEMONFANCLUB_SEEL_FAN
	const_export POKEMONFANCLUB_PIKACHU
	const_export POKEMONFANCLUB_SEEL
	const_export POKEMONFANCLUB_CHAIRMAN
	const_export POKEMONFANCLUB_RECEPTIONIST
	const_export POKEMONFANCLUB_COPYCAT

PokemonFanClub_Object:
	db $d ; border block

	def_warp_events
	warp_event  2,  7, LAST_MAP, 2
	warp_event  3,  7, LAST_MAP, 2

	def_bg_events
	bg_event  1,  0, TEXT_POKEMONFANCLUB_SIGN_1
	bg_event  6,  0, TEXT_POKEMONFANCLUB_SIGN_2

	def_object_events
	object_event  6,  3, SPRITE_FISHER, STAY, LEFT, TEXT_POKEMONFANCLUB_PIKACHU_FAN
	object_event  1,  3, SPRITE_GIRL, STAY, RIGHT, TEXT_POKEMONFANCLUB_SEEL_FAN
	object_event  6,  4, SPRITE_FAIRY, STAY, LEFT, TEXT_POKEMONFANCLUB_PIKACHU
	object_event  1,  4, SPRITE_SEEL, STAY, RIGHT, TEXT_POKEMONFANCLUB_SEEL
	object_event  3,  1, SPRITE_GENTLEMAN, STAY, DOWN, TEXT_POKEMONFANCLUB_CHAIRMAN
	object_event  5,  1, SPRITE_LINK_RECEPTIONIST, STAY, DOWN, TEXT_POKEMONFANCLUB_RECEPTIONIST
	object_event  4,  5, SPRITE_BRUNETTE_GIRL, WALK, LEFT_RIGHT, TEXT_POKEMONFANCLUB_COPYCAT

	def_warps_to POKEMON_FAN_CLUB
EOF

if ! grep -q 'TEXT_POKEMONFANCLUB_COPYCAT' scripts/PokemonFanClub.asm; then
  sed -i '/dw_const PokemonFanClubSign2Text/a \
\tdw_const PokemonFanClubCopycatText,      TEXT_POKEMONFANCLUB_COPYCAT' scripts/PokemonFanClub.asm

  cat << 'EOF' >> scripts/PokemonFanClub.asm

PokemonFanClubCopycatText:
	text_asm
	CheckEvent EVENT_GOT_TM31
	jr nz, .got_item
	ld hl, .IntroText
	call PrintText
	ld b, POKE_DOLL
	call IsItemInBag
	jr z, .done
	ld hl, .PreReceiveText
	call PrintText
	lb bc, TM_MIMIC, 1
	call GiveItem
	jr nc, .bag_full
	ld hl, .ReceivedText
	call PrintText
	ld a, POKE_DOLL
	ldh [hItemToRemoveID], a
	farcall RemoveItemByID
	SetEvent EVENT_GOT_TM31
	jr .done
.bag_full
	ld hl, .NoRoomText
	call PrintText
	jr .done
.got_item
	ld hl, .AfterText
	call PrintText
.done
	jp TextScriptEnd

.IntroText:
	text_far _FanClubCopycatIntroText
	text_end

.PreReceiveText:
	text_far _FanClubCopycatPreReceiveText
	text_end

.ReceivedText:
	text_far _FanClubCopycatReceivedText
	sound_get_item_1
	text_waitbutton
	text_end

.AfterText:
	text_far _FanClubCopycatAfterText
	text_end

.NoRoomText:
	text_far _FanClubCopycatNoRoomText
	text_waitbutton
	text_end
EOF
fi

if ! grep -q '_FanClubCopycatIntroText::' text/PokemonFanClub.asm; then
  cat << 'EOF' >> text/PokemonFanClub.asm

_FanClubCopycatIntroText::
	text "COPYCAT: Hi! Do"
	line "you like #MON?"

	para "They built a huge"
	line "RADIO TOWER over"
	cont "my house in"
	cont "SAFFRON, so I"
	cont "moved here!"

	para "Do you have a"
	line "# DOLL?"
	done

_FanClubCopycatPreReceiveText::
	text "COPYCAT: Oh! A"
	line "cute # DOLL!"
	cont "Can I have it?"
	cont "Trade you TM31!"
	done

_FanClubCopycatReceivedText::
	text "<PLAYER> received"
	line "TM31!@"
	text_end

_FanClubCopycatAfterText::
	text "COPYCAT: Thanks"
	line "for the # DOLL!"
	cont "MIMIC is great!"
	done

_FanClubCopycatNoRoomText::
	text "Make room in your"
	line "bag for TM31!"
	done
EOF
fi

cat << 'EOF' > scripts/RedsHouse1F.asm
RedsHouse1F_Script:
	jp EnableAutoTextBoxDrawing

RedsHouse1F_TextPointers:
	def_text_pointers
	dw_const RedsHouse1FMomText, TEXT_REDSHOUSE1F_MOM
	dw_const RedsHouse1FTVText,  TEXT_REDSHOUSE1F_TV

RedsHouse1FMomText:
	text_asm
	CheckEvent EVENT_SET_CLOCK
	jr nz, .checked_clock
	ld hl, .NoTimeSetText
	call PrintText
	farcall SetClockPrompt
	SetEvent EVENT_SET_CLOCK
	ld hl, .ClockDoneText
	call PrintText
.checked_clock
	ld a, [wStatusFlags4]
	bit BIT_GOT_STARTER, a
	jr nz, .heal
	ld hl, .WakeUpText
	call PrintText
	jr .done
.heal
	call RedsHouse1FMomHealScript
.done
	jp TextScriptEnd

.NoTimeSetText:
	text "MOM: Oh, <PLAYER>!"
	line "You don't have"
	cont "your time set!"

	para "Let's set the day"
	line "and time on your"
	cont "POKéGEAR right"
	cont "now!"
	prompt

.ClockDoneText:
	text "MOM: All set!"
	line "Your clock is"
	cont "running now!"
	prompt

.WakeUpText:
	text_far _RedsHouse1FMomWakeUpText
	text_end

RedsHouse1FMomHealScript:
	ld hl, RedsHouse1FMomYouShouldRestText
	call PrintText
	call GBFadeOutToWhite
	call ReloadMapData
	predef HealParty
	ld a, MUSIC_PKMN_HEALED
	call PlayMusic
	call WaitForSongToFinish
	ld a, [wMapMusicSoundID]
	call PlayMusic
	call GBFadeInFromWhite
	ld hl, RedsHouse1FMomLookingGreatText
	jp PrintText

RedsHouse1FMomYouShouldRestText:
	text_far _RedsHouse1FMomYouShouldRestText
	text_end

RedsHouse1FMomLookingGreatText:
	text_far _RedsHouse1FMomLookingGreatText
	text_end

RedsHouse1FTVText:
	text_asm
	ld a, [wSpritePlayerStateData1FacingDirection]
	cp SPRITE_FACING_UP
	ld hl, .WrongSideText
	jr nz, .got_text
	ld hl, .StandByMeMovieText
.got_text
	call PrintText
	jp TextScriptEnd

.StandByMeMovieText:
	text_far _RedsHouse1FTVStandByMeMovieText
	text_end

.WrongSideText:
	text_far _RedsHouse1FTVWrongSideText
	text_end
EOF

cat << 'EOF' > engine/menus/draw_start_menu.asm
DrawStartMenu::
	CheckEvent EVENT_GOT_POKEDEX
	hlcoord 10, 0
	ld b, $10
	ld c, $08
	jr nz, .drawTextBoxBorder
	hlcoord 10, 0
	ld b, $0e
	ld c, $08
.drawTextBoxBorder
	call TextBoxBorder
	ld a, PAD_DOWN | PAD_UP | PAD_START | PAD_B | PAD_A
	ld [wMenuWatchedKeys], a
	ld a, $02
	ld [wTopMenuItemY], a
	ld a, $0b
	ld [wTopMenuItemX], a
	ld a, [wBattleAndStartSavedMenuItem]
	ld [wCurrentMenuItem], a
	ld [wLastMenuItem], a
	xor a
	ld [wMenuWatchMovingOutOfBounds], a
	ld hl, wStatusFlags5
	set BIT_NO_TEXT_DELAY, [hl]
	hlcoord 12, 2
	CheckEvent EVENT_GOT_POKEDEX
	ld a, $07
	jr z, .storeMenuItemCount
	ld de, StartMenuPokedexText
	call PrintStartMenuItem
	ld a, $08
.storeMenuItemCount
	ld [wMaxMenuItem], a
	ld de, StartMenuPokemonText
	call PrintStartMenuItem
	ld de, StartMenuItemText
	call PrintStartMenuItem
	ld de, wPlayerName
	call PrintStartMenuItem
	ld de, StartMenuPokegearText
	call PrintStartMenuItem
	ld a, [wStatusFlags4]
	bit BIT_LINK_CONNECTED, a
	ld de, StartMenuSaveText
	jr z, .printSaveOrResetText
	ld de, StartMenuResetText
.printSaveOrResetText
	call PrintStartMenuItem
	ld de, StartMenuOptionText
	call PrintStartMenuItem
	ld de, StartMenuExitText
	call PlaceString
	ld hl, wStatusFlags5
	res BIT_NO_TEXT_DELAY, [hl]
	ret

StartMenuPokedexText:
	db "POKéDEX@"
StartMenuPokemonText:
	db "POKéMON@"
StartMenuItemText:
	db "ITEM@"
StartMenuPokegearText:
	db "POKéGEAR@"
StartMenuSaveText:
	db "SAVE@"
StartMenuResetText:
	db "RESET@"
StartMenuExitText:
	db "EXIT@"
StartMenuOptionText:
	db "OPTION@"

PrintStartMenuItem:
	push hl
	call PlaceString
	pop hl
	ld de, SCREEN_WIDTH * 2
	add hl, de
	ret
EOF

cat << 'EOF' > home/start_menu.asm
DisplayStartMenu::
	ld a, BANK(StartMenu_Pokedex)
	ldh [hLoadedROMBank], a
	ld [rROMB], a
	ld a, [wWalkBikeSurfState]
	ld [wWalkBikeSurfStateCopy], a
	ld a, SFX_START_MENU
	call PlaySound
RedisplayStartMenu::
	farcall DrawStartMenu
	farcall PrintSafariZoneSteps
	call UpdateSprites
.loop
	call HandleMenuInput
	ld b, a
	bit B_PAD_UP, a
	jr z, .checkIfDownPressed
	ld a, [wCurrentMenuItem]
	and a
	jr nz, .loop
	ld a, [wLastMenuItem]
	and a
	jr nz, .loop
	CheckEvent EVENT_GOT_POKEDEX
	ld a, 7
	jr nz, .wrapMenuItemId
	dec a
.wrapMenuItemId
	ld [wCurrentMenuItem], a
	call EraseMenuCursor
	jr .loop
.checkIfDownPressed
	bit B_PAD_DOWN, a
	jr z, .buttonPressed
	CheckEvent EVENT_GOT_POKEDEX
	ld a, [wCurrentMenuItem]
	ld c, 8
	jr nz, .checkIfPastBottom
	dec c
.checkIfPastBottom
	cp c
	jr nz, .loop
	xor a
	ld [wCurrentMenuItem], a
	call EraseMenuCursor
	jr .loop
.buttonPressed
	call PlaceUnfilledArrowMenuCursor
	ld a, [wCurrentMenuItem]
	ld [wBattleAndStartSavedMenuItem], a
	ld a, b
	and PAD_B | PAD_START
	jp nz, CloseStartMenu
	call SaveScreenTilesToBuffer2
	CheckEvent EVENT_GOT_POKEDEX
	ld a, [wCurrentMenuItem]
	jr nz, .displayMenuItem
	inc a
.displayMenuItem
	cp 0
	jp z, StartMenu_Pokedex
	cp 1
	jp z, StartMenu_Pokemon
	cp 2
	jp z, StartMenu_Item
	cp 3
	jp z, StartMenu_TrainerInfo
	cp 4
	jp z, StartMenu_Pokegear
	cp 5
	jp z, StartMenu_SaveReset
	cp 6
	jp z, StartMenu_Option
CloseStartMenu::
	call Joypad
	ldh a, [hJoyPressed]
	bit B_PAD_A, a
	jr nz, CloseStartMenu
	call LoadTextBoxTilePatterns
	jp CloseTextDisplay
EOF

if ! grep -q 'StartMenu_Pokegear::' engine/menus/start_sub_menus.asm; then
  cat << 'EOF' >> engine/menus/start_sub_menus.asm
StartMenu_Pokegear::
	farcall OpenTrainerGear
	call LoadTextBoxTilePatterns
	call LoadScreenTilesFromBuffer2
	call Delay3
	call LoadGBPal
	call UpdateSprites
	jp RedisplayStartMenu
EOF
fi

cat << 'EOF' > engine/trainer_gear/trainer_gear.asm
SECTION "Trainer Gear", ROMX
DEF TG_TILE_BLANK   EQU $7f
DEF TG_TILE_MAP     EQU $10
DEF TG_TILE_RADIO   EQU $14
DEF TG_TILE_PHONE   EQU $18
DEF wTGCard         EQU wOverworldMap + $00
DEF wTGRadioStation EQU wOverworldMap + $01
DEF wTGPhoneCursor  EQU wOverworldMap + $02
DEF wTGClockDay     EQU wOverworldMap + $03
DEF wTGClockHour    EQU wOverworldMap + $04
DEF wTGClockMin     EQU wOverworldMap + $05
DEF wTGClockSec     EQU wOverworldMap + $06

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
	hlcoord 2, 15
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
	jr nz, .confirm
	bit B_PAD_UP, a
	jr nz, .hour_up
	bit B_PAD_DOWN, a
	jr nz, .hour_down
	bit B_PAD_RIGHT, a
	jr nz, .min_up
	bit B_PAD_LEFT, a
	jr nz, .min_down
	bit B_PAD_SELECT, a
	jr nz, .day_up
	jr .loop
.day_up
	ld a, [wTGClockDay]
	inc a
	cp 7
	jr c, .save_day
	xor a
.save_day
	ld [wTGClockDay], a
	jr .loop
.hour_up
	ld a, [wTGClockHour]
	inc a
	cp 24
	jr c, .save_hour
	xor a
.save_hour
	ld [wTGClockHour], a
	jr .loop
.hour_down
	ld a, [wTGClockHour]
	and a
	jr nz, .dec_hour
	ld a, 24
.dec_hour
	dec a
	ld [wTGClockHour], a
	jr .loop
.min_up
	ld a, [wTGClockMin]
	inc a
	cp 60
	jr c, .save_min
	xor a
.save_min
	ld [wTGClockMin], a
	jr .loop
.min_down
	ld a, [wTGClockMin]
	and a
	jr nz, .dec_min
	ld a, 60
.dec_min
	dec a
	ld [wTGClockMin], a
	jr .loop
.confirm
	call WriteMBC3Clock
	ld a, SFX_GET_ITEM_1
	call PlaySound
	ret

.PromptLine1:
	db "U/D:Hr L/R:Mn SEL:Dy@"
.DayNames:
	db "SUN@"
	db "MON@"
	db "TUE@"
	db "WED@"
	db "THU@"
	db "FRI@"
	db "SAT@"

WriteMBC3Clock:
	ld a, SRAM_ENABLE
	ld [MBC1SRamEnable], a
	ld a, $0c
	ld [MBC1SRamBankingMode], a
	ld a, $40
	ld [$a000], a
	ld a, $08
	ld [MBC1SRamBankingMode], a
	xor a
	ld [$a000], a
	ld a, $09
	ld [MBC1SRamBankingMode], a
	ld a, [wTGClockMin]
	ld [$a000], a
	ld a, $0a
	ld [MBC1SRamBankingMode], a
	ld a, [wTGClockHour]
	ld [$a000], a
	ld a, $0b
	ld [MBC1SRamBankingMode], a
	ld a, [wTGClockDay]
	ld [$a000], a
	ld a, $0c
	ld [MBC1SRamBankingMode], a
	xor a
	ld [$a000], a
	ld [MBC1SRamEnable], a
	ret

ReadMBC3Clock:
	ld a, SRAM_ENABLE
	ld [MBC1SRamEnable], a
	xor a
	ld [$6000], a
	ld a, $01
	ld [$6000], a
	ld a, $08
	ld [MBC1SRamBankingMode], a
	ld a, [$a000]
	and $3f
	ld [wTGClockSec], a
	ld a, $09
	ld [MBC1SRamBankingMode], a
	ld a, [$a000]
	and $3f
	ld [wTGClockMin], a
	ld a, $0a
	ld [MBC1SRamBankingMode], a
	ld a, [$a000]
	and $1f
	ld [wTGClockHour], a
	ld a, $0b
	ld [MBC1SRamBankingMode], a
	ld a, [$a000]
	and $07
	ld [wTGClockDay], a
	xor a
	ld [MBC1SRamEnable], a
	ret

OpenTrainerGear::
	call ClearScreen
	call ClearSprites
	ld de, TrainerGearGFX
	ld hl, vChars2
	lb bc, BANK(TrainerGearGFX), $20
	call CopyVideoData
	call LoadFontTilePatterns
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
	jr nz, .exit
	bit B_PAD_LEFT, a
	jr nz, .prev_card
	bit B_PAD_RIGHT, a
	jr nz, .next_card
	bit B_PAD_A, a
	jr nz, .press_a
	bit B_PAD_UP, a
	jr nz, .press_up
	bit B_PAD_DOWN, a
	jr nz, .press_down
	jr .loop
.prev_card
	ld a, [wTGCard]
	and a
	jr nz, .dec_card
	ld a, 3
.dec_card
	dec a
	ld [wTGCard], a
	ld a, SFX_SWITCH
	call PlaySound
	call DrawTrainerGearHeader
	call DrawCurrentTrainerGearCard
	jr .loop
.next_card
	ld a, [wTGCard]
	inc a
	cp 3
	jr c, .save_card
	xor a
.save_card
	ld [wTGCard], a
	ld a, SFX_SWITCH
	call PlaySound
	call DrawTrainerGearHeader
	call DrawCurrentTrainerGearCard
	jr .loop
.press_up
	ld a, [wTGCard]
	cp 2
	jr nz, .loop
	ld a, [wTGPhoneCursor]
	and a
	jr z, .loop
	dec a
	ld [wTGPhoneCursor], a
	ld a, SFX_SWITCH
	call PlaySound
	call DrawCurrentTrainerGearCard
	jr .loop
.press_down
	ld a, [wTGCard]
	cp 2
	jr nz, .loop
	ld a, [wTGPhoneCursor]
	cp 3
	jr nc, .loop
	inc a
	ld [wTGPhoneCursor], a
	ld a, SFX_SWITCH
	call PlaySound
	call DrawCurrentTrainerGearCard
	jr .loop
.press_a
	ld a, [wTGCard]
	and a
	jr z, .open_map
	cp 1
	jr z, .tune_radio
	call MakePhoneCall
	call DrawTrainerGearHeader
	call DrawCurrentTrainerGearCard
	jr .loop
.open_map
	predef ShowTownMap
	call ClearScreen
	ld de, TrainerGearGFX
	ld hl, vChars2
	lb bc, BANK(TrainerGearGFX), $20
	call CopyVideoData
	call LoadFontTilePatterns
	call DrawTrainerGearHeader
	call DrawCurrentTrainerGearCard
	jr .loop
.tune_radio
	CheckEvent EVENT_GOT_RADIO_CARD
	jr z, .no_radio_card
	ld a, [wTGRadioStation]
	inc a
	cp 6
	jr c, .save_station
	xor a
.save_station
	ld [wTGRadioStation], a
	ld a, SFX_SWITCH
	call PlaySound
	call DrawCurrentTrainerGearCard
	call PlayCurrentRadioStation
	jr .loop
.no_radio_card
	ld a, SFX_DENIED
	call PlaySound
	hlcoord 2, 14
	ld de, .NeedCardText
	call PlaceString
	jr .loop
.exit
	ld a, [wMapMusicSoundID]
	call PlayMusic
	ret

.NeedCardText:
	db "Need RADIO CARD!@"

DrawTrainerGearHeader:
	hlcoord 0, 0
	ld b, 1
	ld c, 18
	call TextBoxBorder
	hlcoord 1, 1
	ld de, .TabNames
	call PlaceString
	ld a, [wTGCard]
	and a
	jr z, .mark_map
	cp 1
	jr z, .mark_radio
	hlcoord 10, 1
	ld [hl], "▶"
	ret
.mark_map
	hlcoord 1, 1
	ld [hl], "▶"
	ret
.mark_radio
	hlcoord 5, 1
	ld [hl], "▶"
	ret

.TabNames:
	db " MAP RADIO PHONE@"

DrawTrainerGearClock:
	CheckEvent EVENT_SET_CLOCK
	jr nz, .has_clock
	hlcoord 12, 2
	ld de, .UnsetText
	jp PlaceString
.has_clock
	ld a, [wTGClockDay]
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
	hlcoord 0, 3
	ld bc, SCREEN_WIDTH * 15
	ld a, " "
	call ByteFill
	ld a, [wTGCard]
	and a
	jr z, .draw_map
	cp 1
	jr z, .draw_radio
	jp DrawPhoneCard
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
	jp PlaceString
.MapDesc1:
	db "KANTO TOWN MAP@"
.MapDesc2:
	db "Press A to open@"
.MapDesc3:
	db "L/R: Switch Card@"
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
	db "Press A to tune!@"
.NoCardMsg:
	db "Visit SAFFRON TOWER@"
.StationNames:
	dw .St0
	dw .St1
	dw .St2
	dw .St3
	dw .St4
	dw .St5
.St0: db "04.5 OAK'S TALK@"
.St1: db "07.5 PKMN MUSIC@"
.St2: db "10.5 BATTLE BEAT@"
.St3: db "13.5 UNOWN SIGNAL@"
.St4: db "16.5 TOWER CHIMES@"
.St5: db "20.0 ROUTE RADIO@"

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
	ld a, MUSIC_ROUTES1
	jp PlayMusic
.s0
	ld a, MUSIC_OAKS_LAB
	jp PlayMusic
.s1
	ld a, MUSIC_CITIES1
	jp PlayMusic
.s2
	ld a, MUSIC_TRAINER_BATTLE
	jp PlayMusic
.s3
	ld a, MUSIC_DUNGEON2
	jp PlayMusic
.s4
	ld a, MUSIC_POKEMON_TOWER
	jp PlayMusic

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
.PhoneHint: db "A:Call  B:Exit@"

MakePhoneCall:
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
	text "MOM: Hello? Oh,"
	line "hi, <PLAYER>!"

	para "Working hard?"
	line "Come see your MOM"
	cont "sometime!"
	done

.OakCallText:
	text "PROF. OAK: Ah,"
	line "<PLAYER>! You've"
	cont "caught @"
	text_decimal wTempCoins1, 1, 3
	text " #MON"
	cont "so far! Keep up"
	cont "the great work!"
	done

.BillCallText:
	text "BILL: It's me,"
	line "BILL! Your current"
	cont "PC BOX has @"
	text_decimal wTempCoins1, 1, 2
	text_start
	cont "#MON stored!"
	done

.CopycatCallText:
	text "COPYCAT: Hi! I'm"
	line "loving the #MON"
	cont "FAN CLUB!"

	para "My old house is a"
	line "huge RADIO TOWER"
	cont "now!"
	done

TrainerGearGFX:
	INCBIN "gfx/trainer_gear/trainer_gear.2bpp"
RadioGFX:
	INCBIN "gfx/trainer_gear/radio.2bpp"
EOF

if ! grep -q 'INCLUDE "engine/trainer_gear/trainer_gear.asm"' main.asm; then
	printf '\nINCLUDE "engine/trainer_gear/trainer_gear.asm"\n' >> main.asm
fi

PATH=".:$PATH" make -j"$(nproc)"
