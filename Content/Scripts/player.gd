extends CharacterBody2D

var speed := 200.0
var Health := 3

var input_vector := Vector2.ZERO
var last_facing := Vector2.DOWN

var roll_dir := Vector2.ZERO
var roll_timer := 0.0
var cooldown_timer := 0.0
