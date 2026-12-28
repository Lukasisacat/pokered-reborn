SetLastBlackoutMap:
; Set the map to return to when
; blacking out or using Teleport or Dig.
; Safari rest houses don't count.

	push hl
	ld a, [wCurMap + 1]
	and a
	jr nz, .notresthouse
	ld hl, SafariZoneRestHouses
	ld a, [wCurMap]
	ld b, a
.loop
	ld a, [hli]
	cp -1
	jr z, .notresthouse
	cp b
	jr nz, .loop
	jr .done

.notresthouse
	ld a, [wLastMap]
	ld [wLastBlackoutMap], a
	push af
	xor a
	ld [wLastBlackoutMap + 1], a
	pop af
.done
	pop hl
	ret

INCLUDE "data/maps/rest_house_maps.asm"
