class_name PinSpawner
extends RayCast2D

@export var movable_pin_scene: PackedScene
@export var spawn_times: int
@export var spawn_period: float
@export var pin_speed: int

var _spawn_period_frames: int


func _ready() -> void:
	_spawn_period_frames = roundi(spawn_period * 60)


func _physics_process(_delta: float) -> void:
	if spawn_times > 0 and Engine.get_physics_frames() % _spawn_period_frames == 0:
		spawn()
		spawn_times -= 1


func spawn():
	var pin: MovablePin = movable_pin_scene.instantiate()
	pin.normalized_direction = self.target_position.normalized()
	pin.speed = pin_speed
	pin.global_position = self.global_position
	get_parent().add_child(pin)
