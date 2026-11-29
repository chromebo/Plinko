extends Control

@export var level_button: PackedScene
@export_group("Nodes")
@export var button_container: GridContainer
@export var main_menu: Control
@export var close_button: CustomButton
@export_group("Links")
@export var game_settings: GameSettingsLink
@export var game_stats: GameStatsLink
@export var fade_link: FadeLink


func _ready() -> void:
	SaveLoader.save_loaded.connect(_on_save_loaded)
	game_stats.level_finished.connect(_on_save_loaded)
	close_button.pressed.connect(_on_close_pressed)
	visible = false
	LevelLoader.parse_levels()
	draw_level_buttons()


func draw_level_buttons():
	for i in LevelLoader.levels.size():
		var button: CustomButton = level_button.instantiate()
		button.set_text(str(i + 1))
		button.pressed.connect(_on_level_button_pressed.bind(i))
		button_container.add_child(button)


func _on_level_button_pressed(level_number: int):
	game_settings.load_level(LevelLoader.levels[level_number])
	game_stats.current_level = LevelLoader.levels[level_number]
	game_stats.clear_data()
	fade_link.fade_appeared.connect(_on_fade_appeared)
	fade_link.fade()


func _on_fade_appeared():
	fade_link.fade_appeared.disconnect(_on_fade_appeared)
	visible = false
	main_menu.visible = false


func _on_close_pressed():
	visible = false


func _on_save_loaded():
	for i in LevelLoader.levels.size():
		var button: LevelButton = button_container.get_child(i)
		if SaveLoader.current_save.level_stars.size() != LevelLoader.levels.size():
			SaveLoader.current_save.level_stars.resize(LevelLoader.levels.size())
			SaveLoader.current_save.level_records.resize(LevelLoader.levels.size())
			SaveLoader.write_save()
		button.set_stars(SaveLoader.current_save.level_stars[i])
