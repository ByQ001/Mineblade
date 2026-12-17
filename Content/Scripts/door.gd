extends Node2D

@onready var Sprite = $Sprite2D
@export var Health : int = 10
@export var Door_Texture : Texture2D
@export var Door_Broken_Texture : Texture2D
@export var Collision_Size_y : int = 10
@export var Collision_Size_x : int = 10
@export var Scene: String

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Sprite.texture = Door_Texture
	
	$Area2D/CollisionShape2D.shape.size.y = Collision_Size_y - 0.1
	$Area2D/CollisionShape2D.shape.size.x = Collision_Size_x - 0.1
	
	$Door_collision/CollisionShape2D.shape.size.y = Collision_Size_y
	$Door_collision/CollisionShape2D.shape.size.x = Collision_Size_x

func Take_Damage(Damage):
	if Health > 0:
		Health -= Damage
		print("Taked Damage - ", Health)
		if Health <= 0:
			Sprite.texture = Door_Broken_Texture
			$Door_collision/CollisionShape2D.queue_free()
			print("Destroyed!")

func _on_area_2d_body_entered(body: Node2D) -> void:
	if !Global.Event:
		get_tree().change_scene_to_file(Scene)
