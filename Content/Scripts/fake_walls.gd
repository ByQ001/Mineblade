extends Node2D

@export var id: int = 0
@export_group("Textures")
@export var Wall_texture: Texture2D
@export var texture_offset_y: int
@export var texture_offset_x: int
var Health = 3
@onready var sprite = $Wall_texture

func _process(delta: float) -> void:
	sprite.texture = Wall_texture
	sprite.offset.y = texture_offset_y
	sprite.offset.x = texture_offset_x

func Take_Damage(damage):
	Health -= 1
	print("breaking the wall")
	if Health <= 0:
		print("Broken!")
		Surface_cave_data.Fake_walls[id] = true
		queue_free()
