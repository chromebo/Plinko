class_name PlayerBoard
extends CharacterBody2D

const SPEED = 400.0
const UPGRADE_SPEED_PER_LEVEL := 1.25
const UPGRADE_SIZE_PER_LEVEL := Vector2(0.15, 0.15)

@export var hp_upgrade_stages_visual: Dictionary[int, Texture2D]
@export_group("Nodes")
@export var collide_area: Area2D
@export var appearance: TextureRect
@export_group("Links")
@export var input_link: InputLink
@export var game_stats: GameStatsLink
@export var game_settings: GameSettingsLink
@export var sound_link: SoundLink


func _ready() -> void:
	SaveLoader.save_loaded.connect(_on_save_loaded)
	game_settings.level_loaded.connect(_on_level_loaded)
	input_link.data_changed.connect(_on_input)
	collide_area.body_entered.connect(_on_collide_entered)


func _physics_process(_delta: float) -> void:
	move_and_slide()

	velocity.x = move_toward(velocity.x, 0, SPEED)


func move(dir: int):
	velocity.x = (
		dir
		* SPEED
		* (clampf(
			(
				UPGRADE_SPEED_PER_LEVEL
				* SaveLoader.current_save.upgrades[Constants.BoardUpgrades.SPEED]
			),
			1.0,
			INF
		))
	)


func _on_input():
	move(input_link.dir)


func _on_collide_entered(body: Node2D):
	if body is Ball:
		game_stats.collect_ball(body.position, body.egg_type)
		body.queue_free()
		match body.egg_type:
			Constants.EggTypes.ROTTEN:
				sound_link.play(Constants.Sound.ROTTEN_COLLECTED)
				game_stats.change_hp(-1)
			Constants.EggTypes.GOLDEN:
				sound_link.play(Constants.Sound.GOLDEN_COLLECTED)
			_:
				sound_link.play(Constants.Sound.EGG_COLLECTED)


func _on_level_loaded():
	scale = (
		Vector2(game_settings.current_level.board_size, game_settings.current_level.board_size)
		+ UPGRADE_SIZE_PER_LEVEL * SaveLoader.current_save.upgrades[Constants.BoardUpgrades.SIZE]
	)


func _on_save_loaded():
	appearance.texture = hp_upgrade_stages_visual[SaveLoader.current_save.upgrades[
		Constants.BoardUpgrades.HP
	]]
