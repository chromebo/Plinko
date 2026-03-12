extends CanvasLayer

@export var ui_link: UILink

@export var main_menu: Control
@export var sound_link: SoundLink


func _ready() -> void:
	ui_link.main_menu_called.connect(_on_main_menu_called)


func _on_main_menu_called():
	sound_link.play_music(Constants.Music.INGAME)
	main_menu.visible = true
