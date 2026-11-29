class_name ShopLayout
extends Control

@export_group("Nodes")
@export var current_money_container: Container
@export var current_money_label: Label
@export var tabs_container: Container
@export var upgrades_container: Container
@export var skins_container: Container
@export var close_button: CustomButton
@export var upgrades_button: CustomButton
@export var skins_button: CustomButton
@export var coming_soon: TextureRect
@export_group("Links")
@export var sound_link: SoundLink


func _ready() -> void:
	self.visible = false
	upgrades_container.visible = true
	skins_container.visible = false

	close_button.pressed.connect(_on_close_pressed)
	self.visibility_changed.connect(_on_visibility_changed)
	upgrades_button.pressed.connect(_on_upgrade_button_pressed)
	skins_button.pressed.connect(_on_skins_button_pressed)

	SaveLoader.upgrade_bought.connect(_on_upgrade_bought)
	SaveLoader.save_loaded.connect(_on_save_loaded)


func _on_close_pressed():
	self.visible = false


func _on_visibility_changed():
	if visible:
		current_money_label.text = str(SaveLoader.current_save.money)


func _on_upgrade_bought():
	current_money_label.text = str(SaveLoader.current_save.money)


func _on_save_loaded():
	for i in upgrades_container.get_children():
		if i == current_money_container and i == coming_soon:
			continue

		var item_panel: ShopItemPanel = i
		if (
			SaveLoader.current_save.shop_items[item_panel.upgrade_type]
			>= Constants.SHOP_ITEM_TO_MAX_COUNT[item_panel.upgrade_type]
		):
			item_panel.set_disabled()


func _hide_all():
	for i in tabs_container.get_children():
		if i == current_money_container and i == coming_soon:
			continue

		i.visible = false


func _on_upgrade_button_pressed():
	_hide_all()
	upgrades_container.visible = true


func _on_skins_button_pressed():
	_hide_all()
	skins_container.visible = true
