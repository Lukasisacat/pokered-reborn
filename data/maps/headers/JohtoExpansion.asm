	map_header Route31, ROUTE_31, JOHTO, SOUTH
	connection south, Route30, ROUTE_30, 10
	end_map_header

	map_header VioletCity, VIOLET_CITY, JOHTO, WEST | SOUTH
	connection south, Route32, ROUTE_32, 0
	connection west, Route36, ROUTE_36, 0
	end_map_header

	map_header Route36, ROUTE_36, JOHTO, NORTH | EAST
	connection north, Route37, ROUTE_37, 10
	connection east, VioletCity, VIOLET_CITY, 0
	end_map_header

	map_header Route32, ROUTE_32, JOHTO, NORTH | SOUTH
	connection north, VioletCity, VIOLET_CITY, 0
	connection south, Route33, ROUTE_33, 0
	end_map_header

	map_header Route33, ROUTE_33, JOHTO_MODERN, NORTH
	connection north, Route32, ROUTE_32, 0
	end_map_header

	map_header AzaleaTown, AZALEA_TOWN, JOHTO_MODERN, WEST
	connection west, Route34, ROUTE_34, -18
	end_map_header

	map_header Route34, ROUTE_34, JOHTO_MODERN, EAST | NORTH
	connection north, GoldenrodCity, GOLDENROD_CITY, -5
	connection east, AzaleaTown, AZALEA_TOWN, 18
	end_map_header

	map_header GoldenrodCity, GOLDENROD_CITY, JOHTO_MODERN, SOUTH
	connection south, Route34, ROUTE_34, 5
	end_map_header
