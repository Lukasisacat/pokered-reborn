PlayBattleMusic::
	xor a
	ld [wMusicFade], a
	ld [wLowHealthAlarm], a
	dec a ; SFX_STOP_ALL_MUSIC
;	ld [wNewSoundID], a
	call PlaySound
	call DelayFrame
	ld c, 0 ; BANK(Music_GymLeaderBattle)
	ld b, 0 ; not a Johto map
	ld a, [wCurMap + 1]
	and a
	jr nz, .isJohtoMap
	ld a, [wCurMap]
	cp ROUTE_26
	jr c, .checkExtraJohto
	cp GOLDENROD_CITY + 1
	jr c, .isJohtoMap
.checkExtraJohto
	ld a, [wCurMap]
	cp VIOLET_GYM
	jr z, .isJohtoMap
	cp AZALEA_GYM
	jr z, .isJohtoMap
	cp GOLDENROD_GYM
	jr z, .isJohtoMap
	cp SPROUT_TOWER_1F
	jr nz, .checkGymLeader
.isJohtoMap
	ld b, 1 ; Johto map
.checkGymLeader
	ld a, [wGymLeaderNo]
	and a
	jr z, .notGymLeaderBattle
	ld a, MUSIC_GYM_LEADER_BATTLE
	bit 0, b
	jr z, .playSong
	ld a, MUSIC_JOHTO_GYM_BATTLE
	jr .playSong
.notGymLeaderBattle
	ld a, [wCurOpponent]
	cp OPP_ID_OFFSET
	jr c, .wildBattle
	cp OPP_RIVAL3
	jr z, .finalBattle
	cp OPP_LANCE
	jr nz, .normalTrainerBattle
	ld a, MUSIC_GYM_LEADER_BATTLE ; lance also plays gym leader theme
	jr .playSong
.normalTrainerBattle
	ld a, MUSIC_TRAINER_BATTLE
	bit 0, b
	jr z, .playSong
	ld a, MUSIC_JOHTO_TRAINER_BATTLE
	jr .playSong
.finalBattle
	ld a, MUSIC_FINAL_BATTLE
	jr .playSong
.wildBattle
	ld a, MUSIC_WILD_BATTLE
	bit 0, b
	jr z, .playSong
	ld a, MUSIC_JOHTO_WILD_BATTLE
.playSong
	jp PlayMusic
