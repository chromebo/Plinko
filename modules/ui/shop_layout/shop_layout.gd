class_name ShopLayout
extends Control

@export var current_money_label: Label
@export var upgrades_container: Container
@export var close_button: CustomButton
@export var sound_link: SoundLink


func _ready() -> void:
	self.visible = false
	close_button.pressed.connect(_on_close_pressed)
	self.visibility_changed.connect(_on_visibility_changed)
	SaveLoader.upgrade_bought.connect(_on_upgrade_bought)


func _on_close_pressed():
	self.visible = false


func _on_visibility_changed():
	if visible:
		current_money_label.text = str(SaveLoader.current_save.money)


func _on_upgrade_bought():
	current_money_label.text = str(SaveLoader.current_save.money)
