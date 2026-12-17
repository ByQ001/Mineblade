extends Node2D

@export var ore_data: Ore_resource
var Health: int = -1      # -1 means "not set by the spawner"
var Max_health: int
var Ore_id: int = -1
var tracker_entry: Dictionary

@onready var Ambient_particle = $Ambient_particles
@onready var sprite: AnimatedSprite2D = $Ore_texture

func _ready() -> void:
	
	Max_health = ore_data.Max_health
	if Health == -1:
		Health = ore_data.Health
	
	Ambient_particle.one_shot = true
	Ambient_particle.emitting = false
	Ambient_particle.texture = ore_data.Ambient_particles
	Ambient_particle.material = Ambient_particle.material.duplicate()   # unique material per ore
	Ambient_particle.material.particles_anim_h_frames = ore_data.Ambient_particle_frames
	Ambient_particle.anim_speed_min = ore_data.Ambient_particle_speed
	Ambient_particle.anim_speed_max = ore_data.Ambient_particle_speed
	# no preprocess
	
	sprite.sprite_frames = ore_data.Ore_Textures
	sprite.animation = "default"
	$Ore_texture/Stump.texture = ore_data.Stump_texture
	$Ore_texture.offset.y = ore_data.Ore_texture_offset
	$Ore_texture.flip_h = randi_range(0, 1)

	$Breaking_sound.stream = ore_data.Breake_sound
	$Hit_sonud.stream = ore_data.Hit_sound

	$Ore_hit_box/CollisionShape2D.shape.radius = ore_data.Y_size
	$Ore_hit_box/CollisionShape2D.shape.height = ore_data.X_size
	$Ore_hit_box/CollisionShape2D.rotation_degrees = ore_data.Shape_rotation

	$Ambient_particles.emitting = ore_data.Ambient_paticles_enable
	$Ambient_particles.texture = ore_data.Ambient_particles
	$Ambient_particles.material.particles_anim_h_frames = ore_data.Ambient_particle_frames
	$Ambient_particles.anim_speed_min = ore_data.Ambient_particle_speed
	$Ambient_particles.anim_speed_max = ore_data.Ambient_particle_speed
	if ore_data.Ambient_paticles_enable:
		$Ambient_particle_timer.one_shot = true
		$Ambient_particle_timer.start(randf_range(1.0, 5.0))
	update_frame()

func update_frame() -> void:
	var frame_count := sprite.sprite_frames.get_frame_count("default")
	var damage_ratio := 1.0 - float(Health) / Max_health
	sprite.frame = clampi(int(damage_ratio * frame_count), 0, frame_count - 1)	

func Take_Damage(Damage) -> void:
	if Health <= 0:
		return
	Health -= Damage
	Save_to_tracker()
	$Hit_sonud.play()
	if Health <= 0:
		$Breaking_sound.play()
	update_frame()

func Save_to_tracker() -> void:
	for entry in Surface_cave_data.Ore_tracker:
		if entry["Id"] == Ore_id:
			entry["health"] = Health
			return


func _on_ambient_particle_timer_timeout() -> void:
	if $Ore_texture.frame < 2:
		Ambient_particle.restart()
		$Ambient_particle_timer.start(randf_range(Ambient_particle.lifetime + 1.0, 3.0))
