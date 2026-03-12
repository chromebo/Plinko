extends PanelContainer

@export var game_settings: GameSettingsLink
@export var pin_rows_input: LineEdit
@export var y_offset_input: LineEdit
@export var per_studs_range_input: LineEdit
@export var pin_radius_input: LineEdit
@export var ball_radius_input: LineEdit
@export var is_piramidal_pins_input: CheckBox
@export var is_center_spawn: CheckBox


func _ready() -> void:
	y_offset_input.text_changed.connect(_on_settings_changed.bind(y_offset_input))
	per_studs_range_input.text_changed.connect(_on_settings_changed.bind(per_studs_range_input))
	pin_radius_input.text_changed.connect(_on_settings_changed.bind(pin_radius_input))
	ball_radius_input.text_changed.connect(_on_settings_changed.bind(ball_radius_input))
	pin_rows_input.text_changed.connect(_on_settings_changed.bind(pin_rows_input))
	is_piramidal_pins_input.pressed.connect(_on_settings_changed.bind(pin_rows_input))
	is_center_spawn.pressed.connect(_on_settings_changed.bind(pin_rows_input))

	y_offset_input.text = str(game_settings.y_offset)
	per_studs_range_input.text = str(game_settings.per_studs_range)
	pin_radius_input.text = str(game_settings.pin_radius)
	ball_radius_input.text = str(game_settings.ball_radius)
	pin_rows_input.text = str(game_settings.pin_rows)


func _on_settings_changed(new_text: String, _line_edit: LineEdit):
	if !new_text.is_valid_int():
		return
	(
		game_settings
		. change(
			int(y_offset_input.text),
			int(per_studs_range_input.text),
			int(pin_radius_input.text),
			int(ball_radius_input.text),
			int(pin_rows_input.text),
			is_piramidal_pins_input.button_pressed,
			is_center_spawn.button_pressed,
		)
	)
