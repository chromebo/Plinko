class_name MovablePin
extends Pin

@export var normalized_direction: Vector2
@export var speed: int


func _physics_process(_delta: float) -> void:
	self.position += normalized_direction * speed
