@warning_ignore_start("integer_division")
extends Node

@export_group("Nodes")
@export var pins_container: Node2D
@export var balls_container: Node2D
@export var ball_spawner: BallSpawner
@export var ball_eraser: BallEraser
@export var player_board: PlayerBoard

@export_group("Links")
@export var game_settings: GameSettingsLink
@export var game_stats: GameStatsLink
@export var ui_link: UILink

var end_timer: Timer
var end_wait_time: float = 4.0


func _ready() -> void:
	game_settings.data_changed.connect(_on_game_settings_changed)
	game_settings.level_loaded.connect(_on_level_loaded)
	game_settings.pause_setted.connect(_on_pause_setted)
	game_settings.field_cleared.connect(_on_field_cleared)
	game_stats.ball_collected.connect(_on_ball_erased)
	ball_eraser.ball_erased.connect(_on_ball_erased)
	ui_link.main_menu_called.connect(_on_main_menu_called)
	self.process_mode = self.PROCESS_MODE_DISABLED


func apply_settings():
	var stud: Stud

	for y in range(5, game_settings.pin_rows):
		for j in range(1, y - 1):
			stud = Stud.create()
			stud.global_position = Vector2(
				(
					Constants.HALF_SCREEN_WIDTH
					+ (j * game_settings.per_studs_range)
					- y / 2 * game_settings.per_studs_range
				),
				game_settings.y_offset * (y - 3)
			)
			if y % 2 == 0:
				stud.global_position.x += game_settings.per_studs_range / 2
			else:
				pass

			pins_container.add_child(stud)


func clear():
	for i in pins_container.get_children():
		i.queue_free()
	for i in balls_container.get_children():
		i.queue_free()


func _on_game_settings_changed():
	clear()
	apply_settings()


func _on_level_loaded():
	clear()
	self.process_mode = self.PROCESS_MODE_INHERIT
	player_board.position.x = Constants.HALF_SCREEN_WIDTH
	apply_settings()


func _on_pause_setted():
	if game_settings.pause:
		self.set_deferred("process_mode", self.PROCESS_MODE_DISABLED)
	else:
		self.process_mode = self.PROCESS_MODE_INHERIT


func _on_field_cleared():
	clear()


#region End level timer logic


func _on_ball_erased():
	if balls_container.get_child_count() - 1 == 0:
		_on_eggs_gone()


func _on_eggs_gone():
	end_timer = Timer.new()
	end_timer.autostart = true
	end_timer.wait_time = end_wait_time
	end_timer.one_shot = true
	end_timer.timeout.connect(_on_end_round_timeout)
	add_child(end_timer)


func _on_end_round_timeout():
	end_timer.queue_free()
	end_timer = null
	game_stats.end_level()


func _on_main_menu_called():
	self.process_mode = self.PROCESS_MODE_DISABLED
