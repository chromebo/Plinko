@warning_ignore_start("integer_division")
class_name Ball
extends RigidBody2D

const _SELF_UID: String = "uid://00wqokkxx4ie"

@export var texture_collection: BallSources
@export_group("Nodes")
@export var texture: TextureRect
@export var physics_shape: CollisionShape2D
@export_group("Links")
@export var game_settings: GameSettingsLink
var minimal_velocity_for_impulse: float = 5.0

var egg_type: Constants.EggTypes


static func create(_egg_type: Constants.EggTypes) -> Ball:
	var scene: Ball = preload(_SELF_UID).instantiate()
	scene.egg_type = _egg_type
	return scene


func _ready() -> void:
	game_settings.level_loaded.connect(_on_level_loaded)
	physics_shape.shape.radius = game_settings.ball_radius
	self.texture.position = Vector2(
		-game_settings.ball_radius, -game_settings.ball_radius - game_settings.ball_radius / 5
	)
	self.texture.size = Vector2(
		game_settings.ball_radius * 2, game_settings.ball_radius * 2 + game_settings.ball_radius / 5
	)
	set_ball_type(egg_type)


func _physics_process(_delta: float) -> void:
	if linear_velocity.length() < minimal_velocity_for_impulse:
		self.apply_impulse(Vector2([-100, 100].pick_random(), -100))


func _on_level_loaded():
	self.physics_material_override.bounce = game_settings.current_level.ball_bounciness


func set_ball_type(_egg_type: Constants.EggTypes):
	self.egg_type = _egg_type
	self.texture.texture = texture_collection.get_skin_by_egg_type(_egg_type)
	if randf() < 0.5 and !SaveLoader.current_save.equipped_egg_skins[_egg_type].is_empty():
		self.texture.texture = texture_collection.get_skin_by_shop_id(
			SaveLoader.current_save.equipped_egg_skins[_egg_type].pick_random()
		)
	if _egg_type == Constants.EggTypes.OSTRICH:
		self.texture.scale = Vector2(1.2, 1.2)
