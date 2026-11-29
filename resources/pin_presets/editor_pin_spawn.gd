@tool
extends Node

@export_tool_button("launch") var spawn_button: Callable = spawn_pins
@export var pin_rows: int
@export var per_pins_range: int
@export var y_offset: int


func spawn_pins():
	print("EDITOR SCRIPT LAUNCHED")
	var pin: Pin

	for y in range(5, pin_rows):
		for j in range(1, y - 1):
			pin = Pin.create()
			pin.global_position = Vector2(
				Constants.HALF_SCREEN_WIDTH + (j * per_pins_range) - y / 2 * per_pins_range,
				y_offset * (y - 3)
			)
			if y % 2 == 0:
				pin.global_position.x += per_pins_range / 2
			else:
				pass

			self.add_child(pin, Node.INTERNAL_MODE_DISABLED)
			pin.owner = get_tree().edited_scene_root
