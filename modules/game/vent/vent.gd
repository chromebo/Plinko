extends Area2D

@export var wind_trail: TextureRect

var cached_wind_trail_pos: Vector2

var _tween: Tween
var _modulate_tween: Tween


func _ready() -> void:
	cached_wind_trail_pos = wind_trail.position
	wind_trail.modulate.a = 0
	self.gravity_direction = self.gravity_direction.rotated(self.rotation)


func _physics_process(_delta: float) -> void:
	if Engine.get_physics_frames() % 30 == 0:
		_tween = Utils.reset_tween(self, _tween)
		_modulate_tween = Utils.reset_tween(self, _modulate_tween)

		_modulate_tween.tween_property(wind_trail, "modulate:a", 1, 0.25)
		_modulate_tween.tween_property(wind_trail, "modulate:a", 0, 0.25)
		_tween.tween_property(wind_trail, "position:x", cached_wind_trail_pos.x + 400, 0.5).from(
			cached_wind_trail_pos.x
		)
