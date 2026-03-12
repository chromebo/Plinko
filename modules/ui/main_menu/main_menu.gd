extends Control

@export_group("Nodes")
@export var play_button: CustomButton
@export var settings_button: CustomButton
@export var shop_button: CustomButton
@export var level_selector: Control
@export var settings: SettingsLayout
@export var shop_layout: ShopLayout
@export_group("Links")
@export var fade_link: FadeLink


func _ready() -> void:
	play_button.pressed.connect(_on_play_pressed)
	settings_button.pressed.connect(_on_settings_pressed)
	shop_button.pressed.connect(_on_shop_pressed)


func _on_play_pressed():
	fade_link.fade_appeared.connect(_on_fade_appeared)
	fade_link.fade()


func _on_settings_pressed():
	settings.visible = true


func _on_shop_pressed():
	shop_layout.visible = true


func _on_fade_appeared():
	fade_link.fade_appeared.disconnect(_on_fade_appeared)
	level_selector.visible = true
