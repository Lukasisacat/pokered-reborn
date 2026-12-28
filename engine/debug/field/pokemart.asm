; Field debug POKEMART MENU.
; Uses the Spaceworld debug shop item list with Red's real mart menu.

FieldDebug_PokemartMenu:
	ld hl, DebugMart_ItemList
	call LoadItemList
	ld a, PRICEDITEMLISTMENU
	ld [wListMenuID], a
	homecall DisplayPokemartDialogue_
	ld a, FIELDDEBUG_RETURN_REOPEN
	ret

DebugMart_ItemList:
	db 8 ; number of items
	db BICYCLE
	db MOON_STONE
	db ANTIDOTE
	db BURN_HEAL
	db MAX_POTION
	db HYPER_POTION
	db SUPER_POTION
	db POTION
	db -1
