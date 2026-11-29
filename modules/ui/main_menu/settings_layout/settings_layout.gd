class_name SettingsLayout
extends Control

@export var sound_button: CustomButton
@export var music_button: CustomButton
@export var close_button: CustomButton
@export var sound_slider: Slider
@export var music_slider: Slider

var is_sliders_dragged: bool = false

@onready var sound_bus_idx := AudioServer.get_bus_index("Sound")
@onready var music_bus_idx := AudioServer.get_bus_index("Music")


func _ready() -> void:
	self.visible = false
	SaveLoader.save_loaded.connect(_on_save_loaded)
	sound_button.toggled.connect(_on_sound_toggled)
	music_button.toggled.connect(_on_music_toggled)
	close_button.pressed.connect(_on_close_pressed)
	sound_slider.drag_started.connect(func(): is_sliders_dragged = true)
	music_slider.drag_started.connect(func(): is_sliders_dragged = true)
	sound_slider.drag_ended.connect(func(_value): is_sliders_dragged = false)
	music_slider.drag_ended.connect(func(_value): is_sliders_dragged = false)


func _physics_process(_delta: float) -> void:
	if is_sliders_dragged:
		AudioServer.set_bus_volume_linear(sound_bus_idx, sound_slider.value)
		AudioServer.set_bus_volume_linear(music_bus_idx, music_slider.value)


func _on_sound_toggled(toggled_on: bool):
	AudioServer.set_bus_mute(sound_bus_idx, toggled_on)
	SaveLoader.current_save.is_sound_muted = toggled_on
	sound_slider.editable = !toggled_on


func _on_music_toggled(toggled_on: bool):
	AudioServer.set_bus_mute(music_bus_idx, toggled_on)
	SaveLoader.current_save.is_music_muted = toggled_on
	music_slider.editable = !toggled_on


func _on_close_pressed():
	SaveLoader.current_save.sound_volume = sound_slider.value
	SaveLoader.current_save.music_volume = music_slider.value
	SaveLoader.write_save()
	self.visible = false


func _on_save_loaded():
	sound_slider.value = SaveLoader.current_save.sound_volume
	music_slider.value = SaveLoader.current_save.music_volume
	AudioServer.set_bus_volume_linear(sound_bus_idx, sound_slider.value)
	AudioServer.set_bus_volume_linear(music_bus_idx, music_slider.value)
	AudioServer.set_bus_mute(sound_bus_idx, SaveLoader.current_save.is_sound_muted)
	AudioServer.set_bus_mute(music_bus_idx, SaveLoader.current_save.is_music_muted)
	if SaveLoader.current_save.is_music_muted:
		music_button._on_button_toggled(true)
	if SaveLoader.current_save.is_sound_muted:
		sound_button._on_button_toggled(true)
