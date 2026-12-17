extends Resource
class_name Ore_resource

@export_group("Data")
@export var Id: int
@export var Type : String
@export var Health: int
@export var Max_health: int

@export_group("Textures")
@export var Stump_texture: Texture2D
@export var Ore_Textures: SpriteFrames
@export var Ore_texture_offset: int = 23

@export_group("Particles")
@export_subgroup("Hit\\Breake")
@export var Hit_particles: Texture2D
@export var Breake_particles: Texture2D
@export_subgroup("Ambient")
@export var Ambient_paticles_enable: bool
@export var Ambient_particles: Texture2D
@export var Ambient_particle_frames: int
@export var Ambient_particle_speed : float = 1
@export_subgroup("Emittion box")

@export_group("Sounds")
@export var Hit_sound: AudioStream
@export var Breake_sound: AudioStream

@export_group("Collision")
@export var X_size: int
@export var Y_size: int
@export var Shape_rotation : int = 90
