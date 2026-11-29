extends Node

@export var parent_node: PlayerBoard
@export var game_settings: GameSettingsLink
var dir: int
var is_drag: bool
var current_pressed_indexes: Array[int]
var current_pressed_dirs: Array[int]
var last_touch_pos: Vector2


func _ready() -> void:
	game_settings.level_loaded.connect(_on_level_loaded)


##Split screen on two horizontal sides, if touch is on the right side, move right, if on the left side, move left. If mouse button is released, stop movement. If mouse is moved while button is pressed, update direction accordingly.
# func _physics_process(_delta: float) -> void:
# 	if OS.get_name() == "Android":
# 		if !current_pressed_dirs.is_empty() and !is_drag:
# 			parent_node.input(current_pressed_dirs[-1])

# 		if is_drag:
# 			parent_node.input(dir)
# 	elif OS.get_name() == "Windows":
# 		parent_node.input(dir)

# func _on_input(_dir: int):
# 	dir = _dir

# func _input(event: InputEvent) -> void:
# 	if event is InputEventMouseButton:
# 		if event.pressed == true:
# 			_on_input(1 if event.position.x > 590 else -1)

# 		if event.pressed == false:
# 			_on_input(0)

# 	if event is InputEventMouseMotion:
# 		if dir != 0:
# 			_on_input(1 if event.position.x > 590 else -1)

# 	if event is InputEventScreenTouch:
# 		if event.pressed == true:
# 			_on_input(1 if event.position.x > Constants.HALF_SCREEN_WIDTH else -1)
# 			current_pressed_indexes.append(event.index)
# 			current_pressed_dirs.append(1 if event.position.x > Constants.HALF_SCREEN_WIDTH else -1)

# 		if event.pressed == false:
# 			_on_input(0)
# 			var arr_index: int = current_pressed_indexes.find(event.index)
# 			current_pressed_indexes.erase(event.index)
# 			current_pressed_dirs.pop_at(arr_index)
# 			is_drag = false

# 	if event is InputEventScreenDrag:
# 		is_drag = true
# 		_on_input(1 if event.position.x > Constants.HALF_SCREEN_WIDTH else -1)


func _physics_process(_delta: float) -> void:
	if is_drag:
		if parent_node.position.x - last_touch_pos.x > 20:
			dir = -1
		elif parent_node.position.x - last_touch_pos.x < -20:
			dir = 1
		else:
			dir = 0
		parent_node.input(dir)


func _input(event: InputEvent):
	if event is InputEventMouseButton or event is InputEventScreenTouch:
		is_drag = event.pressed

	if is_drag and (event is InputEventMouseMotion or event is InputEventScreenDrag):
		last_touch_pos = event.position


func _on_level_loaded():
	is_drag = false
	current_pressed_dirs.clear()
	current_pressed_indexes.clear()
