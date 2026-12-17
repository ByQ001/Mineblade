extends Line2D

var trail: Array[Vector2] = []
@export var Width = 5
@export var Lenght = 10

func _ready() -> void:
	self.width = Width

func _process(_delta):
	if $"..".swing_stage == 0:
		trail.append(global_position)
		if trail.size() > Lenght:
			trail.pop_front()
	else:
		trail.pop_front()

	points = trail.map(func(p): return to_local(p))
