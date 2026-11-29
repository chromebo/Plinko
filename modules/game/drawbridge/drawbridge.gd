class_name Drawbridge
extends Node2D

@export var action_period: float = 4
@export var first_half: StaticBody2D
@export var second_half: StaticBody2D

var _action_period_frames: int

var _tween: Tween
var _is_raised: bool = false


func _ready() -> void:
	_action_period_frames = roundi(action_period * 60)


func _physics_process(_delta: float) -> void:
	if Engine.get_physics_frames() % _action_period_frames == 0:
		if !_is_raised:
			_tween = Utils.reset_tween(self, _tween)
			_is_raised = not _is_raised
			_tween.tween_property(first_half, "rotation_degrees", -90, 0.5)
			_tween.parallel().tween_property(second_half, "rotation_degrees", 90, 0.5)
		else:
			_tween = Utils.reset_tween(self, _tween)
			_is_raised = not _is_raised
			_tween.tween_property(first_half, "rotation_degrees", 0, 0.5)
			_tween.parallel().tween_property(second_half, "rotation_degrees", 0, 0.5)
