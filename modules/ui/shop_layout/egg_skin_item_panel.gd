class_name SkinItemPanel
extends PanelContainer

@export var price: int
@export var egg_type: Constants.EggTypes
@export var shop_ip: Constants.ShopItems
@export var equipped_icon: Texture2D
@export var unequipped_icon: Texture2D

@export_group("Nodes")
@export var price_label: Label
@export var button: CustomButton

var _tween: Tween


func _ready() -> void:
	button.pressed.connect(_on_buy_pressed)
	SaveLoader.save_loaded.connect(_on_save_loaded)
	price_label.text = str(price)


func _on_buy_pressed():
	if (
		shop_ip in SaveLoader.current_save.available_skins[egg_type]
		or SaveLoader.current_save.money < price
	):
		var cached_pos: Vector2 = self.position
		_tween = Utils.reset_tween(self, _tween)
		for i in 10:
			_tween.tween_property(
				self,
				"position",
				cached_pos + Vector2(randi_range(-50, 50), randi_range(-50, 50)),
				0.02
			)
		_tween.tween_property(self, "position", cached_pos, 0.02)
		return

	SaveLoader.current_save.buy_upgrade(shop_ip, price, egg_type)

	if (
		shop_ip in SaveLoader.current_save.available_skins[egg_type]
		or SaveLoader.current_save.money < price
	):
		set_unequipped()
		button.pressed.disconnect(_on_buy_pressed)
		button.pressed.connect(_on_equip_pressed)


func _on_save_loaded():
	if shop_ip not in SaveLoader.current_save.available_skins[egg_type]:
		return

	button.pressed.disconnect(_on_buy_pressed)
	button.pressed.connect(_on_equip_pressed)

	if shop_ip in SaveLoader.current_save.equipped_egg_skins[egg_type]:
		set_equipped()
	elif shop_ip not in SaveLoader.current_save.equipped_egg_skins[egg_type]:
		set_unequipped()


func set_disabled():
	button.set_disabled(true)
	button.set_icon(equipped_icon, true)


func set_equipped():
	button.set_icon(equipped_icon, true)


func set_unequipped():
	button.set_icon(unequipped_icon, true)


func _on_equip_pressed():
	if shop_ip in SaveLoader.current_save.equipped_egg_skins[egg_type]:
		SaveLoader.current_save.unequip_egg_skin(shop_ip, egg_type)
		set_unequipped()

	elif shop_ip not in SaveLoader.current_save.equipped_egg_skins[egg_type]:
		SaveLoader.current_save.equip_egg_skin(shop_ip, egg_type)
		set_equipped()
