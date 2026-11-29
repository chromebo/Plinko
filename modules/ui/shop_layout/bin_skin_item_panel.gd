class_name BinSkinItemPanel
extends PanelContainer

@export var price: int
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
	SaveLoader.bin_skin_changed.connect(_on_bin_skin_changed)
	price_label.text = str(price)


func _on_buy_pressed():
	if (
		(
			SaveLoader.current_save.shop_items[shop_ip] + 1
			> Constants.SHOP_ITEM_TO_MAX_COUNT[shop_ip]
		)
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

	SaveLoader.current_save.buy_upgrade(shop_ip, price)

	if (
		(
			SaveLoader.current_save.shop_items[shop_ip] + 1
			> Constants.SHOP_ITEM_TO_MAX_COUNT[shop_ip]
		)
		or SaveLoader.current_save.money < price
	):
		set_unequipped()
		button.pressed.disconnect(_on_buy_pressed)
		button.pressed.connect(_on_equip_pressed)


func _on_save_loaded():
	if SaveLoader.current_save.shop_items[shop_ip] < Constants.SHOP_ITEM_TO_MAX_COUNT[shop_ip]:
		return

	button.pressed.disconnect(_on_buy_pressed)
	button.pressed.connect(_on_equip_pressed)

	if SaveLoader.current_save.equipped_bin_skin == shop_ip:
		set_disabled()
	if SaveLoader.current_save.equipped_bin_skin != shop_ip:
		set_unequipped()


func set_disabled():
	button.set_disabled(true)
	button.set_icon(equipped_icon, true)


func set_equipped():
	button.set_icon(equipped_icon, true)


func set_unequipped():
	button.set_icon(unequipped_icon, true)


func _on_bin_skin_changed():
	if (
		SaveLoader.current_save.equipped_bin_skin == shop_ip
		or SaveLoader.current_save.shop_items[shop_ip] < Constants.SHOP_ITEM_TO_MAX_COUNT[shop_ip]
	):
		return

	set_unequipped()
	button.set_disabled(false)


func _on_equip_pressed():
	SaveLoader.current_save.change_bin_skin(shop_ip)
	set_disabled()
