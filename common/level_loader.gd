class_name LevelLoader

const PATH_TO_LEVELS: String = "res://resources/levels/"
static var levels: Array[Level]


class Level:
	var egg_to_count: Dictionary[Constants.EggTypes, int]
	var y_offset: int
	var per_studs_range: int
	var pin_radius: int
	var ball_radius: int
	var pin_rows: int
	var is_piramidal_pins: bool
	var is_center_spawn: bool
	var level_time: float
	var board_size: float

	static func from_dict(dict: Dictionary) -> Level:
		var level_model := Level.new()

		if !(
			dict
			. has_all(
				[
					"PIN_ROWS",
					"TIME",
					"Y_OFFSET",
					"PER_STUDS_RANGE",
					"PIN_RADIUS",
					"BALL_RADIUS",
					"IS_PIRAMIDAL_PINS",
					"IS_CENTER_SPAWN",
					"BOARD_SIZE",
				]
			)
		):
			printerr("Level file has content errors")
			return null

		var raw_eggs_count: Dictionary = dict["EGGS"]
		for key in raw_eggs_count.keys():
			level_model.egg_to_count[Constants.EggTypes[key]] = int(raw_eggs_count[key])

		level_model.pin_rows = dict["PIN_ROWS"]
		level_model.level_time = dict["TIME"]
		level_model.y_offset = dict["Y_OFFSET"]
		level_model.per_studs_range = dict["PER_STUDS_RANGE"]
		level_model.pin_radius = dict["PIN_RADIUS"]
		level_model.ball_radius = dict["BALL_RADIUS"]
		level_model.pin_rows = dict["PIN_ROWS"]
		level_model.is_piramidal_pins = dict["IS_PIRAMIDAL_PINS"]
		level_model.is_center_spawn = dict["IS_CENTER_SPAWN"]
		level_model.board_size = dict["BOARD_SIZE"]

		return level_model


static func parse_levels() -> void:
	for filename in DirAccess.get_files_at(PATH_TO_LEVELS):
		read_level_file(PATH_TO_LEVELS + filename)


static func read_level_file(file_path: String):
	var file := FileAccess.open(file_path, FileAccess.READ)

	if file == null:
		printerr("Can't open file!")
		printerr(file_path)

	var json = JSON.parse_string(file.get_as_text())

	if json == null:
		printerr("Can't parse file!")
		printerr(file_path)

	levels.append(Level.from_dict(json))
