class_name ShopItemPanel
extends PanelContainer

@export var price: int
@export var upgrade_type: Constants.BoardUpgrades
@export var bought_icon: Texture2D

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
		(
			SaveLoader.current_save.upgrades[upgrade_type] + 1
			> Constants.UPGRADE_TO_MAX_LEVEL[upgrade_type]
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

	SaveLoader.current_save.buy_upgrade(upgrade_type, price)

	if (
		SaveLoader.current_save.upgrades[upgrade_type]
		>= Constants.UPGRADE_TO_MAX_LEVEL[upgrade_type]
	):
		set_disabled()


func _on_save_loaded():
	if (
		SaveLoader.current_save.upgrades[upgrade_type]
		< Constants.UPGRADE_TO_MAX_LEVEL[upgrade_type]
	):
		return

	set_disabled()


func set_disabled():
	button.set_disabled(true)
	button.set_icon(bought_icon, true)
