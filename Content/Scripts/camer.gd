extends Camera2D

@export var max_offset: float = 2000.0
@export var smoothing_speed: float = 5.0

func _process(delta: float) -> void:
	var mouse_pos = get_global_mouse_position()
	var player_pos = get_parent().global_position
	
	var target_offset = mouse_pos - player_pos
	target_offset = target_offset.limit_length(max_offset)
	
	offset = offset.lerp(target_offset / 6, smoothing_speed * delta)
