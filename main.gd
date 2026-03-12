extends Node


func _ready() -> void:
	var is_has_save := SaveLoader.read_save()
	if !is_has_save:
		SaveLoader.current_save.level_records.resize(LevelLoader.levels.size())
		SaveLoader.current_save.level_stars.resize(LevelLoader.levels.size())
		SaveLoader.write_save()
