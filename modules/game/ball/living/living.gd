class_name Living
extends Ball

@export var impulse_period_start: float = 0
@export var impulse_period_end: float = 1
@export var impulse_strength: Vector2

var _impulse_period_start_frames: int
var _impulse_period_end_frames: int
var _current_wait_frames: int


func _ready() -> void:
	_impulse_period_start_frames = roundi(impulse_period_start * 60)
	_impulse_period_end_frames = roundi(impulse_period_end * 60)
	_current_wait_frames = randi_range(_impulse_period_start_frames, _impulse_period_end_frames) + 1


func _physics_process(_delta: float) -> void:
	if Engine.get_physics_frames() % _current_wait_frames == 0:
		self.apply_impulse(
			Vector2(impulse_strength.x * [-1, 0, 1].pick_random(), impulse_strength.y)
		)
		_current_wait_frames = (
			randi_range(_impulse_period_start_frames, _impulse_period_end_frames) + 1
		)
