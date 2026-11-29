extends Node

@export var pin: Pin

var _fade_period_frames: int

var _tween: Tween
var _is_faded: bool = false


func _ready() -> void:
	_fade_period_frames = roundi(pin.fade_period * 60) + 1
	if pin.fade_period == 0.0:
		pin.physics_collider_shape.disabled = false
		pin.trigger_shape.disabled = false
		self.queue_free()


func _physics_process(_delta: float) -> void:
	if pin.fade_period != 0.0 and Engine.get_physics_frames() % _fade_period_frames == 0:
		if !_is_faded:
			_tween = Utils.reset_tween(self, _tween)
			_is_faded = not _is_faded

			for i in 3:
				_tween.tween_property(pin, "modulate:a", 0.25, 0.15)
				_tween.tween_property(pin, "modulate:a", 1, 0.15)
			_tween.tween_property(pin, "modulate:a", 0, 0.15)
			_tween.tween_property(pin.physics_collider_shape, "disabled", true, 0.0)
			_tween.tween_property(pin.trigger_shape, "disabled", true, 0.0)
		else:
			_tween = Utils.reset_tween(pin, _tween)
			_is_faded = not _is_faded
			_tween.tween_property(pin, "modulate:a", 1, 0.3)
			_tween.tween_property(pin.physics_collider_shape, "disabled", false, 0.0)
			_tween.tween_property(pin.trigger_shape, "disabled", false, 0.0)
