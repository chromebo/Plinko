class_name PauseLayout
extends Control

@export_group("Nodes")
@export var main_menu_button: CustomButton
@export var restart_button: CustomButton
@export var resume_button: CustomButton
@export_group("Links")
@export var game_settings: GameSettingsLink
@export var game_stats: GameStatsLink
@export var ui_link: UILink


func _ready() -> void:
	self.visible = false
	self.visibility_changed.connect(_on_visiblity_changed)
	main_menu_button.pressed.connect(_on_main_menu_pressed)
	restart_button.pressed.connect(_on_restart_pressed)
	resume_button.pressed.connect(_on_resume_pressed)


func _on_visiblity_changed():
	if visible:
		game_settings.set_pause(true)
	else:
		game_settings.set_pause(false)


func _on_main_menu_pressed():
	self.visible = false
	ui_link.go_to_main_menu()


func _on_restart_pressed():
	self.visible = false
	game_settings.load_level(game_settings.current_level)
	game_stats.clear_data()


func _on_resume_pressed():
	self.visible = false
