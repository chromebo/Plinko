class_name PlayerBoard
extends CharacterBody2D

const SPEED = 400.0
const UPGRADE_SPEED_PER_LEVEL := 1.25
const UPGRADE_SIZE_PER_LEVEL := Vector2(0.15, 0.15)

@export var bin_sources: BinSources
@export_group("Nodes")
@export var game_controller: Node
@export var collide_area: Area2D
@export var appearance: TextureRect
@export_group("Links")
@export var game_stats: GameStatsLink
@export var game_settings: GameSettingsLink
@export var sound_link: SoundLink


func _ready() -> void:
	SaveLoader.save_loaded.connect(_on_save_loaded)
	game_settings.level_loaded.connect(_on_level_loaded)
	collide_area.body_entered.connect(_on_collide_entered)


func _physics_process(_delta: float) -> void:
	move_and_slide()

	velocity.x = move_toward(velocity.x, 0, SPEED)


func move(dir: int):
	var upgrade_speed: float = clampf(
		UPGRADE_SPEED_PER_LEVEL * SaveLoader.current_save.shop_items[Constants.ShopItems.SPEED],
		1.0,
		INF
	)

	var buff_speed_multiplier: float = (
		Constants.SPEED_MULTIPLIER if game_stats.is_speed_active else 1.0
	)

	velocity.x = dir * SPEED * upgrade_speed * buff_speed_multiplier


func input(dir: float):
	move(roundi(dir))


func _on_collide_entered(body: Node2D):
	if body is Ball:
		if body.egg_type not in Constants.BUFFS:
			game_stats.collect_ball(body.position, body.egg_type)

		match body.egg_type:
			Constants.EggTypes.ROTTEN:
				sound_link.play(Constants.Sound.ROTTEN_COLLECTED)
				game_stats.change_hp(-1)
			Constants.EggTypes.GOLDEN:
				sound_link.play(Constants.Sound.GOLDEN_COLLECTED)

			Constants.EggTypes.INVESTMENT, Constants.EggTypes.INVULNERABLE, Constants.EggTypes.TIME, Constants.EggTypes.SPEED:
				game_stats.special_ball_collected(body.egg_type)
				sound_link.play(Constants.Sound.BUFF_PICKUPED)
			_:
				sound_link.play(Constants.Sound.EGG_COLLECTED)
		body.queue_free()


func _on_level_loaded():
	scale = (
		Vector2(1, 1)
		+ UPGRADE_SIZE_PER_LEVEL * SaveLoader.current_save.shop_items[Constants.ShopItems.SIZE]
	)
	scale *= game_settings.current_level.board_size
	_on_save_loaded()


func _on_save_loaded():
	appearance.texture = bin_sources.get_bin_skin_by_shop_id(
		SaveLoader.current_save.equipped_bin_skin
	)
