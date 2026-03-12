@warning_ignore_start("unused_signal")
extends Node

signal save_loaded
signal upgrade_bought

const PATH_TO_SAVE := "user://save.json"
static var current_save := Save.new()


class Save:
	var level_stars: Array[int]
	var level_records: Array[int]
	var money: int
	var upgrades: Dictionary[Constants.BoardUpgrades, int] = {
		Constants.BoardUpgrades.HP: 0,
		Constants.BoardUpgrades.SIZE: 0,
		Constants.BoardUpgrades.SPEED: 0,
	}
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

			save.set(property.name, raw_data[property.name])

		return save

	func to_dict() -> Dictionary:
		var dict := {}

		for property in self.get_property_list():
			if property.usage != PROPERTY_USAGE_SCRIPT_VARIABLE:
				continue

			dict[property.name] = self.get(property.name)

		return dict

	func buy_upgrade(upgrade_type: Constants.BoardUpgrades, price: int):
		money -= price
		upgrades[upgrade_type] += 1
		SaveLoader.write_save()
		SaveLoader.upgrade_bought.emit()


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
	file.close()
	save_loaded.emit()
	return true
