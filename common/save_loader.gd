@warning_ignore_start("unused_signal")
extends Node

signal save_loaded
signal upgrade_bought
signal egg_skin_changed
signal bin_skin_changed

const PATH_TO_SAVE := "user://save.json"
static var current_save := Save.new()


class Save:
	var level_stars: Array[int]
	var level_records: Array[int]
	var money: int
	var shop_items: Dictionary[Constants.ShopItems, int] = {
		Constants.ShopItems.HP: 0,
		Constants.ShopItems.SIZE: 0,
		Constants.ShopItems.SPEED: 0,
		Constants.ShopItems.TIME_EGG: 0,
		Constants.ShopItems.SPEED_EGG: 0,
		Constants.ShopItems.INVESTMENT_EGG: 0,
		Constants.ShopItems.INVULNERABLE_EGG: 0,
		Constants.ShopItems.POOR_BIN: 0,
		Constants.ShopItems.FINE_BIN: 0,
		Constants.ShopItems.RICH_BIN: 0,
		Constants.ShopItems.ROPE_BIN: 0,
		Constants.ShopItems.METAL_BIN: 0,
		Constants.ShopItems.AQUA_BIN: 0,
		Constants.ShopItems.DEFAULT_BIN: 1,
	}
	var available_skins: Dictionary[Constants.EggTypes, Array] = {
		Constants.EggTypes.DEFAULT: [],
		Constants.EggTypes.OSTRICH: [],
		Constants.EggTypes.ROTTEN: [],
		Constants.EggTypes.GOLDEN: [],
		Constants.EggTypes.TIME: [],
		Constants.EggTypes.INVULNERABLE: [],
		Constants.EggTypes.INVESTMENT: [],
		Constants.EggTypes.SPEED: [],
		Constants.EggTypes.BOMB: [],
		Constants.EggTypes.BOUNCE: [],
		Constants.EggTypes.LIVING: [],
	}
	var equipped_egg_skins: Dictionary[Constants.EggTypes, Array] = {
		Constants.EggTypes.DEFAULT: [],
		Constants.EggTypes.OSTRICH: [],
		Constants.EggTypes.ROTTEN: [],
		Constants.EggTypes.GOLDEN: [],
		Constants.EggTypes.TIME: [],
		Constants.EggTypes.INVULNERABLE: [],
		Constants.EggTypes.INVESTMENT: [],
		Constants.EggTypes.SPEED: [],
		Constants.EggTypes.BOMB: [],
		Constants.EggTypes.BOUNCE: [],
		Constants.EggTypes.LIVING: [],
	}
	var equipped_bin_skin: int = Constants.ShopItems.DEFAULT_BIN
	var sound_volume: float = 1.0
	var music_volume: float = 1.0
	var is_sound_muted: bool = false
	var is_music_muted: bool = false

	static func from_dict(raw_data: Dictionary) -> Save:
		var save = Save.new()
		for property in save.get_property_list():
			if property.usage != PROPERTY_USAGE_SCRIPT_VARIABLE:
				continue

			if property.name == "level_stars" or property.name == "level_records":
				var arr: Array[int]
				for i in raw_data[property.name]:
					arr.append(int(i))

				save.set(property.name, arr)
				continue

			if property.name == "shop_items":
				var dict: Dictionary[Constants.ShopItems, int]
				for key in raw_data[property.name].keys():
					dict[int(key)] = int(raw_data[property.name][key])

				save.set(property.name, dict)
				continue

			if property.name == "available_skins" or property.name == "equipped_egg_skins":
				var dict: Dictionary[Constants.EggTypes, Array]
				for key in raw_data[property.name].keys():
					var skin_arr: Array = raw_data[property.name][key]

					skin_arr = skin_arr.map(func(el): return int(el))

					dict[int(key)] = skin_arr

				save.set(property.name, dict)
				continue

			save.set(property.name, raw_data[property.name])

		return save

	func to_dict() -> Dictionary:
		var dict := {}

		print(self.shop_items)

		for property in self.get_property_list():
			if property.usage != PROPERTY_USAGE_SCRIPT_VARIABLE:
				continue

			dict[property.name] = self.get(property.name)

		return dict

	func buy_upgrade(
		upgrade_type: Constants.ShopItems,
		price: int,
		egg_type: Constants.EggTypes = Constants.EggTypes.DEFAULT
	):
		if upgrade_type in shop_items.keys():
			shop_items[upgrade_type] += 1
		else:
			available_skins[egg_type].append(upgrade_type)

		money -= price
		SaveLoader.write_save()
		SaveLoader.upgrade_bought.emit()

	func change_bin_skin(bin_skin_id: Constants.ShopItems):
		equipped_bin_skin = bin_skin_id
		SaveLoader.write_save()
		SaveLoader.bin_skin_changed.emit()

	func equip_egg_skin(skin_id: Constants.ShopItems, egg_type: Constants.EggTypes):
		equipped_egg_skins[egg_type].append(skin_id)
		SaveLoader.write_save()
		SaveLoader.egg_skin_changed.emit()

	func unequip_egg_skin(skin_id: Constants.ShopItems, egg_type: Constants.EggTypes):
		equipped_egg_skins[egg_type].erase(skin_id)
		SaveLoader.write_save()
		SaveLoader.egg_skin_changed.emit()


func _ready() -> void:
	upgrade_bought.connect(write_save)


func write_save():
	var file := FileAccess.open(PATH_TO_SAVE, FileAccess.WRITE)
	file.store_string(JSON.stringify(current_save.to_dict()))
	file.close()


func read_save() -> bool:
	if !FileAccess.file_exists(PATH_TO_SAVE):
		printerr("Save file doesn't found!")
		return false

	var file := FileAccess.open(PATH_TO_SAVE, FileAccess.READ)
	if !file:
		printerr(FileAccess.get_open_error())
		return false

	var raw_data: Dictionary = JSON.parse_string(file.get_as_text())

	current_save = Save.from_dict(raw_data)
	print(current_save.to_dict())
	file.close()
	save_loaded.emit()
	return true
