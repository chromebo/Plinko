@warning_ignore_start("integer_division")
class_name BallSpawner
extends Marker2D

signal eggs_gone

@export var balls_container: Node2D
@export var game_settings: GameSettingsLink
var egg_to_count: Dictionary[Constants.EggTypes, int]
var eggs_last: int
var drop_egg_period_in_frames: int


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


func spawn_ball(egg_type: Constants.EggTypes):
	var ball: Ball = Ball.create(egg_type)

	var random_x_offset_range: Array = range(
		-game_settings.per_studs_range / 2, game_settings.per_studs_range / 2
	)

	if random_x_offset_range.size() <= 2:
		return

	var random_x_offset: int = random_x_offset_range.pick_random()

	ball.position = Vector2(Constants.HALF_SCREEN_WIDTH + random_x_offset, 0)
	balls_container.add_child(ball)
	ball.apply_impulse(Vector2([-100, 100].pick_random(), 0))


func level_setup(level: LevelLoader.Level):
	egg_to_count = level.egg_to_count.duplicate()
	eggs_last = level.egg_to_count.values().reduce(func(accum, number): return accum + number, 0.0)
	drop_egg_period_in_frames = roundi(60 / (eggs_last / level.level_time))


func _on_level_loaded():
	level_setup(game_settings.current_level)
