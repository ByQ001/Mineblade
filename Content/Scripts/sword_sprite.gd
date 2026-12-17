extends Sprite2D

@onready var Sword = $".."
var swing_normal_offset
var swing_stage = 1
var speed
var swing_offset

func _ready() -> void:
	speed = Sword.Speed
	swing_offset = (90 + Sword.Damage / 2)

func _process(delta: float) -> void:
	swing_normal_offset = (90 + Sword.Damage / 2)
	var target_angle = global_position.angle_to_point(get_global_mouse_position())
	target_angle += deg_to_rad(swing_offset)
	rotation = lerp_angle(rotation, target_angle, (4.0 + speed) * delta)
	if Input.is_action_just_pressed("Attack"):
		if swing_stage == 1:
			Swing(-swing_normal_offset)
		elif swing_stage == 2:
			Swing(swing_normal_offset)

func Swing(target: float):
	var next_swing
	if swing_stage == 1:
		next_swing = 2
	else:
		next_swing = 1
	swing_stage = 0
	var tween = create_tween()
	tween.tween_property(self, "swing_offset", target, speed)\
		.set_trans(Tween.TRANS_SPRING)\
		.set_ease(Tween.EASE_OUT)
	await get_tree().create_timer(speed / 2.5).timeout
	flip_v = !flip_v
	await get_tree().create_timer(speed / 3).timeout
	swing_stage = next_swing
