@warning_ignore_start("integer_division")
@warning_ignore_start("narrowing_conversion")
class_name BallSpawner
extends Marker2D

signal eggs_gone

@export var bomb_scene: PackedScene
@export var bounce_scene: PackedScene
@export var living_scene: PackedScene

@export var balls_container: Node2D
@export var game_settings: GameSettingsLink
var egg_to_count: Dictionary[Constants.EggTypes, int]
var eggs_last: int
var drop_egg_period_in_frames: int
var available_buffs: Array
var is_center_spawn: bool


func _ready() -> void:
	game_settings.level_loaded.connect(_on_level_loaded)


func _physics_process(_delta: float) -> void:
	if Engine.get_physics_frames() % drop_egg_period_in_frames == 0 and eggs_last != 0:
		var eggs_dropped := clampi(randi_range(1, 3), 0, eggs_last)
		eggs_last = clampi(eggs_last - eggs_dropped, 0, eggs_last)

		if eggs_last == 0:
			eggs_gone.emit()

		for i in eggs_dropped:
			var egg_type: Constants.EggTypes = egg_to_count.keys().pick_random()
			egg_to_count[egg_type] -= 1
			if egg_to_count[egg_type] <= 0:
				egg_to_count.erase(egg_type)
			spawn_ball(egg_type)

		if !available_buffs.is_empty() and randf() < Constants.BUFF_SPAWN_CHANCE:
			print("SPAWN BUFF")
			spawn_ball(available_buffs.pick_random())

		if randf() < 0.15:
			spawn_ball(
				(
					[Constants.EggTypes.BOMB, Constants.EggTypes.BOUNCE, Constants.EggTypes.LIVING]
					. pick_random()
				)
			)


func spawn_ball(egg_type: Constants.EggTypes):
	var ball: Ball

	match egg_type:
		Constants.EggTypes.BOMB:
			ball = bomb_scene.instantiate()
			ball.egg_type = egg_type

		Constants.EggTypes.BOUNCE:
			ball = bounce_scene.instantiate()
			ball.egg_type = egg_type

		Constants.EggTypes.LIVING:
			ball = living_scene.instantiate()
			ball.egg_type = egg_type

		_:
			ball = Ball.create(egg_type)

	var random_x_offset_range: Array = range(
		-game_settings.per_studs_range / 2, game_settings.per_studs_range / 2
	)

	if random_x_offset_range.size() <= 2:
		return

	var random_x_offset: int = random_x_offset_range.pick_random()

	if is_center_spawn:
		ball.position = Vector2(Constants.HALF_SCREEN_WIDTH + random_x_offset, 0 - 200)
	else:
		ball.position = Vector2i(randi_range(0 + 100, Constants.SCREEN_RESOLUTION.x - 100), 0 - 200)
	balls_container.add_child(ball)
	ball.apply_impulse(Vector2([-100, 100].pick_random(), 0))


func level_setup(level: LevelLoader.Level):
	egg_to_count = level.egg_to_count.duplicate()
	eggs_last = level.egg_to_count.values().reduce(func(accum, number): return accum + number, 0.0)
	drop_egg_period_in_frames = roundi(60 / (eggs_last / level.level_time))
	is_center_spawn = level.is_center_spawn


func _on_level_loaded():
	level_setup(game_settings.current_level)
	available_buffs = []
	for buff in Constants.BUFFS:
		if SaveLoader.current_save.shop_items[Constants.BUFF_TO_UPGRADE[buff]] > 0:
			available_buffs.append(buff)
