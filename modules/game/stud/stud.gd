class_name Stud
extends StaticBody2D

const _SELF_UID: String = "uid://bkde5g0uqwbv8"

@export var texture_list: Array[Texture2D]
@export_group("Nodes")
@export var physics_collider_shape: CollisionShape2D
@export var texture: TextureRect
@export var collide_trigger: Area2D
@export var trigger_shape: CollisionShape2D
@export_group("Links")
@export var game_settings: GameSettingsLink
@export var sound_link: SoundLink

var tween: Tween


static func create() -> Stud:
	var scene: Stud = preload(_SELF_UID).instantiate()
	return scene


func _ready() -> void:
	texture.texture = texture_list.pick_random()
	texture.position = Vector2(-game_settings.pin_radius, -game_settings.pin_radius)
	texture.size = Vector2(game_settings.pin_radius * 2, game_settings.pin_radius * 2)
	physics_collider_shape.shape.radius = game_settings.pin_radius
	trigger_shape.shape.radius = game_settings.pin_radius

	collide_trigger.body_entered.connect(_on_collide_entered)


func _on_collide_entered(body: Node2D):
	if body is Ball:
		sound_link.play(Constants.Sound.EGG_COLLIDE)
		start_bounce()


func start_bounce():
	tween = Utils.reset_tween(self, tween)
	tween.tween_property(texture, "scale", Vector2(1.2, 0.8), 0.1)
	tween.tween_property(texture, "scale", Vector2(1, 1), 0.1)
