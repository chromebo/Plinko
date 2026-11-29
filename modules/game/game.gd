@warning_ignore_start("integer_division")
extends Node

const PIN_PRESET_EXTENSION := ".tscn"

@export var level_theme_to_bg_texture: Dictionary[Constants.LevelThemes, Texture2D]
@export_dir var pin_presets_folder: String
@export var pin_buff_spawn_period: float

@export_group("Nodes")
@export var bg: TextureRect
@export var vignette: TextureRect
@export var pins_container: Node2D
@export var balls_container: Node2D
@export var ball_spawner: BallSpawner
@export var ball_eraser: BallEraser
@export var player_board: PlayerBoard

@export_group("Links")
@export var game_settings: GameSettingsLink
@export var game_stats: GameStatsLink
@export var ui_link: UILink

var pin_presets: Array[PackedScene]
var current_pin_preset: Node2D
var end_timer: Timer
var end_wait_time: float = 4.0
var is_eggs_gone: bool = false
var pin_buff_spawn_frames: int


func _ready() -> void:
	for i in range(1, DirAccess.get_files_at(pin_presets_folder).size() + 1):
		pin_presets.append(load(pin_presets_folder + "/" + str(i) + PIN_PRESET_EXTENSION))

	# for filename in DirAccess.get_files_at(pin_presets_folder):
	# pin_presets.append(load(pin_presets_folder + "/" + filename))

	game_settings.data_changed.connect(clear)
	game_settings.level_loaded.connect(_on_level_loaded)
	game_settings.pause_setted.connect(_on_pause_setted)
	game_settings.field_cleared.connect(clear)
	game_stats.time_activated.connect(_on_time_activated)
	game_stats.investment_activated.connect(_on_investment_activated)
	game_stats.invulnerable_activated.connect(_on_invulnerable_activated)
	game_stats.speed_activated.connect(_on_speed_activated)

	ball_spawner.eggs_gone.connect(func(): is_eggs_gone = true)
	ui_link.main_menu_called.connect(_on_main_menu_called)

	pin_buff_spawn_frames = roundi(pin_buff_spawn_period * 60)
	self.process_mode = self.PROCESS_MODE_DISABLED


func _physics_process(_delta: float) -> void:
	if (
		is_eggs_gone
		and balls_container.get_child_count() == 0
		and Engine.get_physics_frames() % 180 == 0
	):
		game_stats.end_level()

	if current_pin_preset != null and Engine.get_physics_frames() % pin_buff_spawn_frames == 0:
		var child := current_pin_preset.get_child(
			randi_range(0, current_pin_preset.get_child_count() - 1)
		)
		if child is Pin:
			child.impose_buff()


func clear():
	Engine.time_scale = 1.0
	game_stats.is_time_active = false
	game_stats.is_investment_active = false
	game_stats.is_invulnerable_active = false
	game_stats.is_speed_active = false
	vignette.modulate = Color.BLACK

	if current_pin_preset != null:
		current_pin_preset.queue_free()
		current_pin_preset = null
	for i in balls_container.get_children():
		i.queue_free()


func _on_level_loaded():
	clear()
	bg.texture = level_theme_to_bg_texture[game_settings.current_level.theme]
	is_eggs_gone = false
	self.process_mode = self.PROCESS_MODE_INHERIT
	vignette.modulate = Color.BLACK
	player_board.position.x = Constants.HALF_SCREEN_WIDTH
	current_pin_preset = pin_presets[game_settings.current_level.pin_preset].instantiate()
	self.add_child(current_pin_preset)


func _on_pause_setted():
	if game_settings.pause:
		self.set_deferred("process_mode", self.PROCESS_MODE_DISABLED)
	else:
		self.process_mode = self.PROCESS_MODE_INHERIT


func _on_main_menu_called():
	clear()
	self.process_mode = self.PROCESS_MODE_DISABLED


#region Buffs timers logic


func _on_time_activated():
	Engine.time_scale = 0.5
	var timer := _create_buff_timer(Constants.TIME_DURATION)
	timer.timeout.connect(
		(
			(func(_timer):
				game_stats.is_time_active = false
				Engine.time_scale = 1.0
				_timer.queue_free())
			. bind(timer)
		)
	)


func _on_investment_activated():
	var timer := _create_buff_timer(Constants.INVESTMENT_DURATION)
	timer.timeout.connect(
		(
			(func(_timer):
				game_stats.is_investment_active = false
				_timer.queue_free())
			. bind(timer)
		)
	)


func _on_invulnerable_activated():
	var timer := _create_buff_timer(Constants.INVULNERABLE_DURATION)
	timer.timeout.connect(
		(
			(func(_timer):
				game_stats.is_invulnerable_active = false
				_timer.queue_free())
			. bind(timer)
		)
	)


func _on_speed_activated():
	var timer := _create_buff_timer(Constants.SPEED_DURATION)
	timer.timeout.connect(
		(
			(func(_timer):
				game_stats.is_speed_active = false
				_timer.queue_free())
			. bind(timer)
		)
	)


func _create_buff_timer(duration: float) -> Timer:
	var timer := Timer.new()
	timer.autostart = true
	timer.one_shot = true
	timer.wait_time = duration
	balls_container.add_child(timer)
	return timer
