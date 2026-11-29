class_name Pin
extends RigidBody2D

const _SELF_UID: String = "uid://bkde5g0uqwbv8"

@export var bounce_override: float
@export var fade_period: float = 0.0
@export var type: Constants.PinTypes

@export_group("Nodes")
@export var physics_collider_shape: CollisionShape2D
@export var texture: TextureRect
@export var collide_trigger: Area2D
@export var trigger_shape: CollisionShape2D
@export var light: PointLight2D
@export var light_rays: TextureRect
@export_group("Links")
@export var game_settings: GameSettingsLink
@export var sound_link: SoundLink
@export_group("Collections")
@export var sources: PinSources

var is_can_give_buff: bool = false
var hp := 10
var pin_type: Constants.PinTypes = Constants.PinTypes.values().pick_random()
var _bounce_tween: Tween
var _shiny_tween: Tween


static func create() -> Pin:
	var scene: Pin = preload(_SELF_UID).instantiate()
	return scene


func _ready() -> void:
	match pin_type:
		Constants.PinTypes.DEFAULT:
			pass
		Constants.PinTypes.RUBBER:
			if bounce_override != 0:
				pass

			bounce_override = 5
		Constants.PinTypes.DESCTRUCTIBLE:
			pass
		Constants.PinTypes.RESOUNDING:
			pass

	light.enabled = false
	light.texture.width = game_settings.pin_radius * 2
	light.texture.height = game_settings.pin_radius * 2
	light_rays.modulate.a = 0

	light_rays.size = Vector2(game_settings.pin_radius * 2 * 2, game_settings.pin_radius * 2 * 2)
	light_rays.position = Vector2(-game_settings.pin_radius * 2, -game_settings.pin_radius * 2)

	# self.physics_material_override = PhysicsMaterial.new()
	# if bounce_override != 0.0:
	# 	self.physics_material_override.bounce = bounce_override

	if game_settings.current_level != null:
		set_theme(game_settings.current_level.theme)
	texture.position = Vector2(-game_settings.pin_radius, -game_settings.pin_radius)
	texture.size = Vector2(game_settings.pin_radius * 2, game_settings.pin_radius * 2)
	physics_collider_shape.shape.radius = game_settings.pin_radius
	trigger_shape.shape.radius = game_settings.pin_radius
	pin_type = type

	collide_trigger.body_entered.connect(_on_collide_entered)


func _physics_process(_delta: float) -> void:
	if is_can_give_buff and Engine.get_physics_frames() % 60 == 0:
		pulse_light()


func _on_collide_entered(body: Node2D):
	if body is Ball:
		if pin_type != Constants.PinTypes.DESCTRUCTIBLE:
			pass
			play_sound_by_theme(game_settings.current_level.theme)

		if pin_type == Constants.PinTypes.DESCTRUCTIBLE:
			sound_link.play(Constants.Sound.EGG_COLLIDE)
			hp -= 1
			if hp <= 0:
				play_sound_by_theme(game_settings.current_level.theme)
				self.queue_free()

		start_bounce()

		if is_can_give_buff:
			body.set_ball_type(Constants.BUFFS.pick_random())
			is_can_give_buff = false
			set_shiny(false)


func start_bounce():
	_bounce_tween = Utils.reset_tween(self, _bounce_tween)
	_bounce_tween.tween_property(texture, "scale", Vector2(1.2, 0.8), 0.1)
	_bounce_tween.tween_property(texture, "scale", Vector2(1, 1), 0.1)


func set_theme(theme_id: Constants.LevelThemes):
	match theme_id:
		Constants.LevelThemes.APPARTAMENTS:
			texture.texture = sources.appartaments_textures[pin_type]
		Constants.LevelThemes.BASEMENT:
			texture.texture = sources.basement_textures[pin_type]
		Constants.LevelThemes.BARN:
			texture.texture = sources.barn_textures[pin_type]
		Constants.LevelThemes.FIELD:
			texture.texture = sources.field_textures[pin_type]


func set_shiny(_bool: bool):
	_shiny_tween = Utils.reset_tween(self, _shiny_tween)

	if _bool:
		light.enabled = true
		light_rays.modulate.a = 0.5
		_shiny_tween.tween_property(light, "energy", 1, 0.5).from(0)
		# _shiny_tween.parallel().tween_property(light_rays, "modulate:a", 1, 0.5)
	else:
		_shiny_tween.tween_property(light, "energy", 0, 0.5)
		_shiny_tween.parallel().tween_property(light_rays, "modulate:a", 0, 0.5)
		_shiny_tween.tween_property(light, "enabled", false, 0.0)


func pulse_light():
	_shiny_tween = Utils.reset_tween(self, _shiny_tween)
	_shiny_tween.tween_property(light, "texture_scale", 5, 0.5).from(1)
	_shiny_tween.parallel().tween_property(light_rays, "rotation_degrees", 180, 0.5).from(0)

	_shiny_tween.tween_property(light, "texture_scale", 1, 0.5).from(5)
	_shiny_tween.parallel().tween_property(light_rays, "rotation_degrees", 0, 0.5).from(180)


func impose_buff():
	is_can_give_buff = true
	set_shiny(true)
	var timer := Timer.new()
	timer.autostart = true
	timer.one_shot = true
	timer.wait_time = 5.0
	timer.timeout.connect(_on_buff_timeout.bind(timer))
	self.add_child(timer)


func _on_buff_timeout(timer: Timer):
	timer.queue_free()
	set_shiny(false)
	is_can_give_buff = false


func play_sound_by_theme(theme: Constants.LevelThemes):
	match game_settings.current_level.theme:
		Constants.LevelThemes.BARN:
			sound_link.play(sources.barn_sounds[pin_type])
		Constants.LevelThemes.APPARTAMENTS:
			sound_link.play(sources.appartaments_sounds[pin_type])
		Constants.LevelThemes.BASEMENT:
			sound_link.play(sources.basement_sounds[pin_type])
		Constants.LevelThemes.FIELD:
			sound_link.play(sources.field_sounds[pin_type])
