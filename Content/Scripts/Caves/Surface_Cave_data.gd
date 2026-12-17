extends Node

var Ore_tracker :Array = [
]

var Fake_walls : Array = [
	false,
	false,
	false
]

func find_ore(id: int) -> Dictionary:
	for entry in Ore_tracker:
		if entry["id"] == id:
			return entry
	return {}
