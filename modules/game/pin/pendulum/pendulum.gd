class_name Pendulum
extends Pin

@export var move_vector: Vector2
@export var move_period_start: float = 0.5
@export var move_period_end: float = 1.5
@export var move_length: float = 1.0
var _tween: Tween
var _cached_init_pos: Vector2
var _cached_pivot: Vector2

var _move_period_start_frames: int
var _move_period_end_frames: int
var _current_wait_frames: int


func _ready() -> void:
	super()
	_cached_init_pos = self.position
	_cached_pivot = self.position + Vector2(0, move_vector.y)

	_move_period_start_frames = roundi(move_period_start * 60)
	_move_period_end_frames = roundi(move_period_end * 60)
	_current_wait_frames = randi_range(_move_period_start_frames, _move_period_end_frames) + 1

	_tween = Utils.reset_tween(self, _tween)
	for i in [-1, 1]:
		_tween.tween_method(change_pos.bind(i), 0.0, 1.0, move_length / 2.0).set_trans(
			Tween.TRANS_SINE
		)
		_tween.tween_method(change_pos.bind(i), 1.0, 0.0, move_length / 2.0).set_trans(
			Tween.TRANS_SINE
		)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(_delta: float) -> void:
	if !_tween.is_running() and Engine.get_physics_frames() % _current_wait_frames == 0:
		_tween = Utils.reset_tween(self, _tween)
		for i in [-1, 1]:
			_tween.tween_method(change_pos.bind(i), 0.0, 1.0, move_length / 2.0).set_trans(
				Tween.TRANS_SINE
			)
			_tween.tween_method(change_pos.bind(i), 1.0, 0.0, move_length / 2.0).set_trans(
				Tween.TRANS_SINE
			)


func change_pos(value: float, dir: int):
	self.position = (_cached_pivot + move_vector.rotated(lerp(0.0, deg_to_rad(90 * dir), value)))
