class_name JunkSpawner
extends RayCast2D

@export var junk_scene: PackedScene
@export var spawn_period_start: float = 0
@export var spawn_period_end: float = 2
@export var speed: int

var spawn_period_start_frames: int
var spawn_period_end_frames: int
var _current_wait_frames: int


func _ready() -> void:
	spawn_period_start_frames = roundi(spawn_period_start * 60)
	spawn_period_end_frames = roundi(spawn_period_end * 60)
	_current_wait_frames = randi_range(spawn_period_start_frames, spawn_period_end_frames) + 1


func _physics_process(_delta: float) -> void:
	if Engine.get_physics_frames() % _current_wait_frames == 0:
		spawn().apply_impulse(target_position.rotated(self.rotation) * speed)
		self.rotation_degrees = randi_range(-30, 30)
		_current_wait_frames = randi_range(spawn_period_start_frames, spawn_period_end_frames)


func spawn() -> Junk:
	var junk: Junk = junk_scene.instantiate()
	get_parent().add_child(junk)
	junk.global_position = self.global_position
	return junk
