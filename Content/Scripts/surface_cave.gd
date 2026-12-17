extends Node2D

const Ore_scene = preload("uid://bv4vqm5tnahs1")

const Ore_types = {
	"Copper": preload("uid://dgcgfcet2mcnj"),
	"Gold": preload("uid://3afxx0fa30vn")
}

@onready var Ore_spawn_areas = $Ore_spawn_areas

func _ready() -> void:
	if Surface_cave_data.Ore_tracker.is_empty():
		Generate_ores()
	Spawn_ores()
	Set_Fake_walls()

func Set_Fake_walls():
	for child in $"Fake Walls".get_children():
		var id = child.id 
		if Surface_cave_data.Fake_walls[id]:
			child.queue_free()

func Generate_ores() -> void:
	for id in range(randi_range(20, 30)):
		var pos = Vector2(Gen_position())
		if randf() > 0.10:
			Surface_cave_data.Ore_tracker.append({
				"Id": id,
				"health": 20,
				"position": pos,
				"type": "Copper"
			})
		else:
			Surface_cave_data.Ore_tracker.append({
				"Id": id,
				"health": 10,
				"position": pos,
				"type": "Gold"
			})

func Spawn_ores() -> void:
	for entry in Surface_cave_data.Ore_tracker:
		if not Ore_types.has(entry["type"]):
			continue
		var ore = Ore_scene.instantiate()
		ore.ore_data = Ore_types[entry["type"]]
		ore.Health = entry["health"]
		ore.Ore_id = entry["Id"]
		$"Y-sort/Ores".add_child(ore)
		ore.global_position = entry["position"]

func Gen_position():
	var area: Polygon2D = Ore_spawn_areas.get_children().pick_random()
	var polygon = area.polygon
	var rect = Rect2(polygon[0], Vector2.ZERO)
	for point in polygon:
		rect = rect.expand(point)
	while true:
		var pos = Vector2(
			randf_range(rect.position.x, rect.end.x),
			randf_range(rect.position.y, rect.end.y)
			)
		if Geometry2D.is_point_in_polygon(pos, polygon):
			print("Spawn position: ", pos)
			return area.to_global(pos)
