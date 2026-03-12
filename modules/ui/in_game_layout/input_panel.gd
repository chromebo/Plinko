extends PanelContainer

@export var input_res: InputLink
var dir: int
var is_drag: bool
var current_pressed_indexes: Array[int]
var current_pressed_dirs: Array[int]


func _ready() -> void:
	pass


func _physics_process(_delta: float) -> void:
	if OS.get_name() == "Android":
		if !current_pressed_dirs.is_empty() and !is_drag:
			input_res.change(current_pressed_dirs[-1])

		if is_drag:
			input_res.change(dir)
	elif OS.get_name() == "Windows":
		input_res.change(dir)


func _on_input(_dir: int):
	dir = _dir


func _input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		if event.pressed == true:
			_on_input(1 if event.position.x > 590 else -1)

		if event.pressed == false:
			_on_input(0)

	if event is InputEventMouseMotion:
		if dir != 0:
			_on_input(1 if event.position.x > 590 else -1)

	if event is InputEventScreenTouch:
		if event.pressed == true:
			_on_input(1 if event.position.x > Constants.HALF_SCREEN_WIDTH else -1)
			current_pressed_indexes.append(event.index)
			current_pressed_dirs.append(1 if event.position.x > Constants.HALF_SCREEN_WIDTH else -1)

		if event.pressed == false:
			_on_input(0)
			var arr_index: int = current_pressed_indexes.find(event.index)
			current_pressed_indexes.erase(event.index)
			current_pressed_dirs.pop_at(arr_index)
			is_drag = false

	if event is InputEventScreenDrag:
		is_drag = true
		_on_input(1 if event.position.x > Constants.HALF_SCREEN_WIDTH else -1)
