class_name BuffProgressBar
extends PanelContainer

@export var progressbar: TextureProgressBar
var _tween: Tween


func start(length: float):
	self.visible = true
	_tween = Utils.reset_tween(self, _tween)
	_tween.tween_property(progressbar, "value", 0, length).from(1)
	_tween.parallel().tween_property(self, "modulate:a", 1, 0.5).from(0)
	_tween.tween_property(self, "visible", false, 0)
