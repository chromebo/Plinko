@warning_ignore_start("integer_division")
class_name Ball
extends RigidBody2D

const _SELF_UID: String = "uid://00wqokkxx4ie"

@export var texture_dict: Dictionary[Constants.EggTypes, Texture2D]
@export_group("Nodes")
@export var texture: TextureRect
@export var physics_shape: CollisionShape2D
@export_group("Links")
@export var game_settings: GameSettingsLink

var egg_type: Constants.EggTypes


static func create(_egg_type: Constants.EggTypes) -> Ball:
	var scene: Ball = preload(_SELF_UID).instantiate()
	scene.egg_type = _egg_type
	return scene


func _ready() -> void:
	physics_shape.shape.radius = game_settings.ball_radius
	self.texture.position = Vector2(
		-game_settings.ball_radius, -game_settings.ball_radius - game_settings.ball_radius / 5
	)
	self.texture.size = Vector2(
		game_settings.ball_radius * 2, game_settings.ball_radius * 2 + game_settings.ball_radius / 5
	)
	self.texture.texture = texture_dict[egg_type]
	if egg_type == Constants.EggTypes.OSTRICH:
		self.texture.scale = Vector2(1.2, 1.2)
		self.modulate.r += 3
