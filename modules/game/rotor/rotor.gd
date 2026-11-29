class_name Rotor
extends StaticBody2D

@export var speed: int
@export var is_randomize_speed: bool


func _ready() -> void:
	if is_randomize_speed:
		speed = randi_range(-150, 150)
		speed = clampi(speed, -25, -150) if speed < 0 else clampi(speed, 25, 150)


func _physics_process(delta: float) -> void:
	self.rotation_degrees += delta * speed
