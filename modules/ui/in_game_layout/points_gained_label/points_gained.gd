class_name PointsGainedLabel
extends Label

const _SELF_UID: String = "uid://bt7de2r0oj557"
var _tween: Tween


static func create(egg_type: Constants.EggTypes, points: int) -> PointsGainedLabel:
	var scene: PointsGainedLabel = preload(_SELF_UID).instantiate()
	scene.text = "+" + str(points) if points > 0 else str(points)

	match egg_type:
		Constants.EggTypes.DEFAULT:
			scene.modulate = Color.WHITE
		Constants.EggTypes.GOLDEN:
			scene.modulate = Color.GOLD
		Constants.EggTypes.OSTRICH:
			scene.modulate = Color.GREEN
		Constants.EggTypes.ROTTEN:
			scene.modulate = Color.RED

	return scene


func start_tween():
	_tween = Utils.reset_tween(self, _tween)
	_tween.tween_property(self, "position:y", position.y - 50, 0.5)
	_tween.tween_property(self, "modulate:a", 0, 0.5)
