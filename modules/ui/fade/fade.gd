extends ColorRect

@export var fade_link: FadeLink
var _tween: Tween


func _ready() -> void:
	fade_link.fade_started.connect(start_fade)


func start_fade():
	_tween = Utils.reset_tween(self, _tween)
	_tween.tween_property(self, "modulate:a", 1, 0.25)
	_tween.tween_callback(fade_link.fade_appeared.emit)
	_tween.tween_property(self, "modulate:a", 0, 0.25)
