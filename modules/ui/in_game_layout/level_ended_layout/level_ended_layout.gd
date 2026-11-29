@warning_ignore_start("integer_division")
class_name LevelEndedLayout
extends PanelContainer

@export var star_full: Texture2D
@export var star_empty: Texture2D
@export_group("Nodes")
@export var menu_button: CustomButton
@export var restart_button: CustomButton
@export var next_button: CustomButton
@export var star_1: TextureRect
@export var star_1_light: PointLight2D
@export var star_2: TextureRect
@export var star_2_light: PointLight2D
@export var star_3: TextureRect
@export var star_3_light: PointLight2D
@export var points_label: Label
@export var best_label: Label
@export var money_gained_label: Label
@export var tab_header_label: Label
@export var win_setup: Container
@export var lose_setup: Container
@export_group("Links")
@export var game_stats: GameStatsLink
@export var game_settings: GameSettingsLink
@export var ui_link: UILink
@export var sound_link: SoundLink

var stars: Array[TextureRect]
var star_lights: Array[PointLight2D]


func _ready() -> void:
	stars = [star_1, star_2, star_3]
	star_lights = [star_1_light, star_2_light, star_3_light]
	self.visible = false
	self.visibility_changed.connect(_on_visiblity_changed)
	game_stats.level_finished.connect(_on_level_finished)
	menu_button.pressed.connect(_on_menu_pressed)
	restart_button.pressed.connect(_on_restart_pressed)


func _on_level_finished():
	self.visible = true
	sound_link.stop_music()
	next_button.set_disabled(true)

	points_label.text = str(game_stats.points)
	_setup_layout(game_stats.current_level_stars)


func _setup_layout(current_level_stars: int):
	if current_level_stars == 0:
		tab_header_label.text = "FAILED"
		sound_link.play(Constants.Sound.LOSE)
		win_setup.visible = false
		lose_setup.visible = true
		return

	tab_header_label.text = "SUCCESS"
	sound_link.play(Constants.Sound.WIN)
	win_setup.visible = true
	lose_setup.visible = false

	for i in 3:
		stars[i].texture = star_empty
		star_lights[i].enabled = false

	var next_level_index: int = LevelLoader.levels.find(game_settings.current_level) + 1
	if current_level_stars > 0 and LevelLoader.levels.size() - 1 >= next_level_index:
		next_button.set_disabled(false)
		next_button.pressed.connect(_on_next_pressed.bind(next_level_index))

	for i in current_level_stars:
		stars[i].texture = star_full
		star_lights[i].enabled = true

	if game_stats.is_new_record:
		best_label.text = "NEW RECORD!"
	else:
		best_label.text = (
			"BEST: " + str(SaveLoader.current_save.level_records[next_level_index - 1])
		)

	money_gained_label.text = "+" + str(game_stats.gained_money)


func _on_menu_pressed():
	if next_button.pressed.is_connected(_on_next_pressed):
		next_button.pressed.disconnect(_on_next_pressed)
	self.visible = false
	ui_link.go_to_main_menu()
	game_stats.clear_data()


func _on_restart_pressed():
	game_settings.load_level(game_settings.current_level)
	game_stats.clear_data()
	self.visible = false


func _on_next_pressed(next_level_index: int):
	next_button.pressed.disconnect(_on_next_pressed)
	game_settings.load_level(LevelLoader.levels[next_level_index])
	game_stats.clear_data()
	game_stats.current_level = LevelLoader.levels[next_level_index]
	self.visible = false


func _on_visiblity_changed():
	if visible:
		game_settings.set_pause(true)
	else:
		game_settings.set_pause(false)
