extends Node2D

var Damage = 2
var Speed = 0.8

func _on_hurt_box_body_entered(body: Node2D) -> void:
	if body.is_in_group("Enemy"):
		if body.has_method("Take_Damage"):
			body.Take_Damage(Damage)
