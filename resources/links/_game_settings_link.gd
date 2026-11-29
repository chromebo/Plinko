@warning_ignore_start("unused_signal")
class_name GameSettingsLink
extends Resource

signal data_changed
signal level_loaded
signal pause_setted
signal field_cleared

var y_offset: int = 200
var per_studs_range: int = 250
var pin_radius: int = 30
var ball_radius: int = 25
var pin_rows: int = 12
var is_piramidal_pins: bool
var is_center_spawn: bool

var current_level: LevelLoader.Level
var pause: bool


func change(
	new_y_offset: int,
	new_per_studs_range: int,
	new_pin_radius: int,
	new_ball_radius: int,
	new_pin_rows: int,
	new_is_piramidal_pins: bool,
	new_is_center_spawn: bool,
) -> void:
	y_offset = new_y_offset
	per_studs_range = new_per_studs_range
	pin_radius = new_pin_radius
	ball_radius = new_ball_radius
	pin_rows = new_pin_rows
	is_piramidal_pins = new_is_piramidal_pins
	is_center_spawn = new_is_center_spawn

	data_changed.emit()


func load_level(level: LevelLoader.Level):
	clear_field()
	current_level = level

	pin_rows = level.pin_rows
	y_offset = level.y_offset
	per_studs_range = level.per_studs_range
	pin_radius = level.pin_radius
	ball_radius = level.ball_radius
	pin_rows = level.pin_rows
	is_piramidal_pins = level.is_piramidal_pins
	is_center_spawn = level.is_center_spawn
	level_loaded.emit()


func set_pause(_bool: bool):
	pause = _bool
	pause_setted.emit()


func clear_field():
	field_cleared.emit()
