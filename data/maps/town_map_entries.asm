MACRO outdoor_map
	dn \2, \1
	dw \3
ENDM

; the appearance of towns and routes in the town map
ExternalMapEntries:
	table_width 3
	; x, y, name
	outdoor_map  2, 11, PalletTownName
	outdoor_map  2,  8, ViridianCityName
	outdoor_map  2,  3, PewterCityName
	outdoor_map 10,  2, CeruleanCityName
	outdoor_map 14,  5, LavenderTownName
	outdoor_map 10,  9, VermilionCityName
	outdoor_map  7,  5, CeladonCityName
	outdoor_map  8, 13, FuchsiaCityName
	outdoor_map  2, 15, CinnabarIslandName
	outdoor_map  0,  2, IndigoPlateauName
	outdoor_map 10,  5, SaffronCityName
	outdoor_map  0,  0, PalletTownName ; unused
	outdoor_map  2, 10, Route1Name
	outdoor_map  2,  6, Route2Name
	outdoor_map  4,  3, Route3Name
	outdoor_map  8,  2, Route4Name
	outdoor_map 10,  3, Route5Name
	outdoor_map 10,  8, Route6Name
	outdoor_map  8,  5, Route7Name
	outdoor_map 13,  5, Route8Name
	outdoor_map 13,  2, Route9Name
	outdoor_map 14,  4, Route10Name
	outdoor_map 12,  9, Route11Name
	outdoor_map 14,  9, Route12Name
	outdoor_map 13, 11, Route13Name
	outdoor_map 11, 12, Route14Name
	outdoor_map 10, 13, Route15Name
	outdoor_map  5,  5, Route16Name
	outdoor_map  4,  8, Route17Name
	outdoor_map  6, 13, Route18Name
	outdoor_map  6, 15, Route19Name
	outdoor_map  4, 15, Route20Name
	outdoor_map  2, 13, Route21Name
	outdoor_map  0,  8, Route22Name
	outdoor_map  0,  6, Route23Name
	outdoor_map 10,  1, Route24Name
	outdoor_map 11,  0, Route25Name
		outdoor_map 0, 8, Route26Name
	outdoor_map 0, 10, Route27Name
	outdoor_map 15, 10, NewBarkTownName
	outdoor_map 14, 10, Route29Name
	outdoor_map 10, 10, CherrygroveCityName
	outdoor_map 10,  8, Route30Name
	outdoor_map 10,  5, Route31Name
	outdoor_map  8,  5, VioletCityName
	outdoor_map  6,  5, Route36Name
	outdoor_map  8,  9, Route32Name
	outdoor_map  8, 13, Route33Name
	outdoor_map  6, 13, AzaleaTownName
	outdoor_map  4, 12, Route34Name
	outdoor_map  4,  9, GoldenrodCityName

	assert_table_length FIRST_INDOOR_MAP


MACRO indoor_map
	db INDOORGROUP_\1
	dn \3, \2
	dw \4
ENDM

; the appearance of buildings and dungeons in the town map
InternalMapEntries:
	table_width 4
	; indoor map group, x, y, name
	indoor_map PALLET_TOWN,         2, 11, PalletTownName
	indoor_map VIRIDIAN_CITY,       2,  8, ViridianCityName
	indoor_map ROUTE_2,             2,  6, Route2Name
	indoor_map VIRIDIAN_FOREST,     2,  4, ViridianForestName
	indoor_map PEWTER_CITY,         2,  3, PewterCityName
	indoor_map MT_MOON,             6,  2, MountMoonName
	indoor_map CERULEAN_CITY,      10,  2, CeruleanCityName
	indoor_map ROUTE_4,             5,  2, Route4Name
	indoor_map CERULEAN_CITY_2,    10,  2, CeruleanCityName
	indoor_map ROUTE_5,            10,  4, Route5Name
	indoor_map ROUTE_6,            10,  6, Route6Name
	indoor_map ROUTE_7,             9,  5, Route7Name
	indoor_map ROUTE_8,            11,  5, Route8Name
	indoor_map ROCK_TUNNEL,        14,  3, RockTunnelName
	indoor_map POWER_PLANT,        15,  4, PowerPlantName
	indoor_map ROUTE_11,           13,  9, Route11Name
	indoor_map ROUTE_12,           14,  7, Route12Name
	indoor_map SEA_COTTAGE,        12,  0, SeaCottageName
	indoor_map VERMILION_CITY,     10,  9, VermilionCityName
	indoor_map SS_ANNE,             9, 10, SSAnneName
	indoor_map VICTORY_ROAD,        0,  4, VictoryRoadName
	indoor_map POKEMON_LEAGUE,      0,  2, PokemonLeagueName
	indoor_map UNDERGROUND_PATH,   10,  5, UndergroundPathName
	indoor_map POKEMON_LEAGUE_2,    0,  2, PokemonLeagueName
	indoor_map UNDERGROUND_PATH_2, 10,  5, UndergroundPathName
	indoor_map CELADON_CITY,        7,  5, CeladonCityName
	indoor_map LAVENDER_TOWN,      14,  5, LavenderTownName
	indoor_map POKEMON_TOWER,      15,  5, PokemonTowerName
	indoor_map LAVENDER_TOWN_2,    14,  5, LavenderTownName
	indoor_map FUCHSIA_CITY,        8, 13, FuchsiaCityName
	indoor_map SAFARI_ZONE,         8, 12, SafariZoneName
	indoor_map FUCHSIA_CITY_2,      8, 13, FuchsiaCityName
	indoor_map SEAFOAM_ISLANDS,     5, 15, SeafoamIslandsName
	indoor_map VERMILION_CITY_2,   10,  9, VermilionCityName
	indoor_map FUCHSIA_CITY_3,      8, 13, FuchsiaCityName
	indoor_map POKEMON_MANSION,     2, 15, PokemonMansionName
	indoor_map CINNABAR_ISLAND,     2, 15, CinnabarIslandName
	indoor_map INDIGO_PLATEAU,      0,  2, IndigoPlateauName
	indoor_map SAFFRON_CITY,       10,  5, SaffronCityName
	indoor_map ROUTE_15,            9, 13, Route15Name
	indoor_map ROUTE_16,            4,  5, Route16Name
	indoor_map ROUTE_12_2,         14, 10, Route12Name
	indoor_map ROUTE_18,            7, 13, Route18Name
	indoor_map SEAFOAM_ISLANDS_2,   5, 15, SeafoamIslandsName
	indoor_map ROUTE_22,            0,  7, Route22Name
	indoor_map VICTORY_ROAD_2,      0,  4, VictoryRoadName
	indoor_map ROUTE_12_3,         14,  7, Route12Name
	indoor_map VERMILION_CITY_3,   10,  9, VermilionCityName
	indoor_map DIGLETTS_CAVE,       3,  4, DiglettsCaveName
	indoor_map VICTORY_ROAD_3,      0,  4, VictoryRoadName
	indoor_map ROCKET_HQ,           7,  5, RocketHQName
	indoor_map SILPH_CO,           10,  5, SilphCoName
	indoor_map POKEMON_MANSION_2,   2, 15, PokemonMansionName
	indoor_map SAFARI_ZONE_2,       8, 12, SafariZoneName
	indoor_map CERULEAN_CAVE,       9,  1, CeruleanCaveName
	indoor_map LAVENDER_TOWN_3,    14,  5, LavenderTownName
	indoor_map CERULEAN_CITY_3,    10,  2, CeruleanCityName
	indoor_map ROCK_TUNNEL_2,      14,  3, RockTunnelName
	indoor_map SILPH_CO_2,         10,  5, SilphCoName
	indoor_map POKEMON_LEAGUE_3,    0,  2, PokemonLeagueName
	assert_table_length NUM_INDOOR_MAP_GROUPS
	db -1 ; end

MACRO johto_map_entry
	db LOW(\1), HIGH(\1)
	dn \3, \2
	dw \4
ENDM

; Johto-specific and shared interiors that are not in the Kanto indoor groups.
; Shared interiors are normally redirected through wLastMap before this table.
JohtoMapEntries:
	table_width 5
	johto_map_entry VIOLET_GYM, 8, 5, VioletCityName
	johto_map_entry SPROUT_TOWER_1F, 8, 5, VioletCityName
	johto_map_entry SPROUT_TOWER_2F, 8, 5, VioletCityName
	johto_map_entry SPROUT_TOWER_3F, 8, 5, VioletCityName
	johto_map_entry VIOLET_POKECENTER, 8, 5, VioletCityName
	johto_map_entry VIOLET_MART, 8, 5, VioletCityName
	johto_map_entry ROUTE_31_VIOLET_GATE, 8, 5, VioletCityName
	johto_map_entry AZALEA_GYM, 6, 13, AzaleaTownName
	johto_map_entry SLOWPOKE_WELL_1F, 6, 13, AzaleaTownName
	johto_map_entry SLOWPOKE_WELL_B1F, 6, 13, AzaleaTownName
	johto_map_entry ROUTE_33_AZALEA_GATE, 6, 13, AzaleaTownName
	johto_map_entry GOLDENROD_GYM, 4, 9, GoldenrodCityName
	johto_map_entry GOLDENROD_DEPT_STORE_1F, 4, 9, GoldenrodCityName
	johto_map_entry GOLDENROD_DEPT_STORE_2F, 4, 9, GoldenrodCityName
	johto_map_entry GOLDENROD_DEPT_STORE_3F, 4, 9, GoldenrodCityName
	johto_map_entry GOLDENROD_RADIO_TOWER_1F, 4, 9, GoldenrodCityName
	johto_map_entry GOLDENROD_RADIO_TOWER_2F, 4, 9, GoldenrodCityName
	johto_map_entry JOHTO_HOUSE_7, 15, 10, NewBarkTownName
	johto_map_entry JOHTO_HOUSE_9, 15, 10, NewBarkTownName
	johto_map_entry JOHTO_HOUSE_10, 15, 10, NewBarkTownName
	johto_map_entry JOHTO_HOUSE_12, 15, 10, NewBarkTownName
	johto_map_entry JOHTO_HOUSE1, 15, 10, NewBarkTownName
	johto_map_entry JOHTO_POKECENTER_MAP, 10, 10, CherrygroveCityName
	johto_map_entry JOHTO_MART_MAP, 10, 10, CherrygroveCityName
	johto_map_entry JOHTO_SCHOOL, 10, 10, CherrygroveCityName
	johto_map_entry JOHTO_HOUSE2, 10, 10, CherrygroveCityName
	johto_map_entry GOLD_HOUSE, 4, 9, GoldenrodCityName
	johto_map_entry ROUTE_37, 6, 4, Route37Name
	johto_map_entry ECRUTEAK_CITY, 6, 3, EcruteakCityName
	johto_map_entry ECRUTEAK_POKECENTER_1F, 6, 3, EcruteakCityName
	johto_map_entry ECRUTEAK_MART, 6, 3, EcruteakCityName
	johto_map_entry DANCE_THEATER, 6, 3, EcruteakCityName
	johto_map_entry TIN_TOWER_1F, 6, 3, EcruteakCityName
	johto_map_entry TIN_TOWER_2F, 6, 3, EcruteakCityName
	johto_map_entry BURNED_TOWER_1F, 6, 3, EcruteakCityName
	johto_map_entry ILEX_FOREST, 6, 13, AzaleaTownName
	johto_map_entry ILEX_SHRINE, 6, 13, AzaleaTownName
	johto_map_entry ILEX_SHRINE_VAULT, 6, 13, AzaleaTownName
	johto_map_entry TIN_TOWER_3F, 6, 3, EcruteakCityName
	johto_map_entry TIN_TOWER_4F, 6, 3, EcruteakCityName
	johto_map_entry OLIVINE_CITY, 2, 4, OlivineCityName
	johto_map_entry CIANWOOD_CITY, 2, 7, CianwoodCityName
	johto_map_entry MAHOGANY_TOWN, 10, 3, MahoganyTownName
	johto_map_entry BLACKTHORN_CITY, 12, 3, BlackthornCityName
	johto_map_entry ROUTE_35, 4, 7, Route35Name
	johto_map_entry NATIONAL_PARK, 5, 6, NationalParkName
	johto_map_entry ROUTE_38, 5, 3, Route38Name
	johto_map_entry ROUTE_39, 3, 3, Route39Name
	johto_map_entry ROUTE_40, 2, 5, Route40Name
	johto_map_entry ROUTE_41, 2, 6, Route41Name
	johto_map_entry ROUTE_42, 8, 3, Route42Name
	johto_map_entry ROUTE_43, 10, 2, Route43Name
	johto_map_entry ROUTE_44, 11, 3, Route44Name
	johto_map_entry ROUTE_45, 12, 5, Route45Name
	johto_map_entry ROUTE_46, 13, 7, Route46Name
	johto_map_entry LAKE_OF_RAGE, 8, 2, LakeOfRageName
	johto_map_entry RUINS_OF_ALPH, 8, 14, RuinsOfAlphName
	johto_map_entry DRAGON_DEN, 12, 3, BlackthornCityName
	johto_map_entry ICE_PATH_1F, 12, 3, BlackthornCityName
	johto_map_entry ICE_PATH_B1F, 12, 3, BlackthornCityName
	johto_map_entry WHIRL_ISLANDS_1F, 2, 7, CianwoodCityName
	johto_map_entry DARK_CAVE, 13, 7, Route46Name
	johto_map_entry UNION_CAVE_1F, 2, 7, CianwoodCityName
	johto_map_entry UNION_CAVE_B1F, 2, 7, CianwoodCityName
	johto_map_entry OLIVINE_POKECENTER, 2, 4, OlivineCityName
	johto_map_entry OLIVINE_MART, 2, 4, OlivineCityName
	johto_map_entry OLIVINE_GYM, 2, 4, OlivineCityName
	johto_map_entry OLIVINE_LIGHTHOUSE, 2, 4, OlivineCityName
	johto_map_entry CIANWOOD_POKECENTER, 2, 7, CianwoodCityName
	johto_map_entry CIANWOOD_MART, 2, 7, CianwoodCityName
	johto_map_entry CIANWOOD_GYM, 2, 7, CianwoodCityName
	johto_map_entry CIANWOOD_PHARMACY, 2, 7, CianwoodCityName
	johto_map_entry MAHOGANY_POKECENTER, 10, 3, MahoganyTownName
	johto_map_entry MAHOGANY_MART, 10, 3, MahoganyTownName
	johto_map_entry MAHOGANY_GYM, 10, 3, MahoganyTownName
	johto_map_entry BLACKTHORN_POKECENTER, 12, 3, BlackthornCityName
	johto_map_entry BLACKTHORN_MART, 12, 3, BlackthornCityName
	johto_map_entry BLACKTHORN_GYM, 12, 3, BlackthornCityName
	johto_map_entry CHERRYGROVE_POKECENTER, 10, 10, CherrygroveCityName
	johto_map_entry CHERRYGROVE_MART, 10, 10, CherrygroveCityName
	johto_map_entry AZALEA_POKECENTER, 6, 13, AzaleaTownName
	johto_map_entry AZALEA_MART, 6, 13, AzaleaTownName
	johto_map_entry GOLDENROD_POKECENTER, 4, 9, GoldenrodCityName
	johto_map_entry GOLDENROD_MART, 4, 9, GoldenrodCityName
	johto_map_entry ECRUTEAK_GYM, 6, 3, EcruteakCityName
	johto_map_entry CHERRYGROVE_GUIDE_HOUSE, 10, 10, CherrygroveCityName
	johto_map_entry CHERRYGROVE_HOUSE, 10, 10, CherrygroveCityName
	johto_map_entry CHERRYGROVE_ACADEMY, 10, 10, CherrygroveCityName
	johto_map_entry VIOLET_HOUSE, 8, 5, VioletCityName
	johto_map_entry VIOLET_HOUSE2, 8, 5, VioletCityName
	johto_map_entry AZALEA_KURT_HOUSE, 6, 13, AzaleaTownName
	johto_map_entry AZALEA_HOUSE, 6, 13, AzaleaTownName
	johto_map_entry GOLDENROD_BIKE_SHOP, 4, 9, GoldenrodCityName
	johto_map_entry GOLDENROD_FLOWER_SHOP, 4, 9, GoldenrodCityName
	johto_map_entry OLIVINE_HOUSE, 2, 4, OlivineCityName
	johto_map_entry CIANWOOD_HOUSE, 2, 7, CianwoodCityName
	johto_map_entry MAHOGANY_HOUSE, 10, 3, MahoganyTownName
	johto_map_entry MAHOGANY_LODGE, 10, 3, MahoganyTownName
	johto_map_entry MAHOGANY_ROCKET_HOUSE, 10, 3, MahoganyTownName
	johto_map_entry MAHOGANY_SCHOOL, 10, 3, MahoganyTownName
	johto_map_entry BLACKTHORN_HOUSE, 12, 3, BlackthornCityName
	johto_map_entry ROUTE_26_HOUSE, 0, 8, Route26Name
	johto_map_entry ROUTE_26_HOUSE2, 0, 8, Route26Name
	johto_map_entry ROUTE_27_HOUSE, 0, 10, Route27Name
	johto_map_entry ROUTE_30_HOUSE, 10, 8, Route30Name
	johto_map_entry ROUTE_34_DAYCARE, 4, 12, Route34Name
	db $ff, $ff
