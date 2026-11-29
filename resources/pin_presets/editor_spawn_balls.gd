extends Node2D

@export var ball_scene: PackedScene


func _physics_process(_delta: float) -> void:
	if Engine.get_physics_frames() % 30 != 0:
		return

	for i in randi_range(1, 3):
		var egg_type: Constants.EggTypes = Constants.EggTypes.values().pick_random()
		spawn_ball(egg_type)


func spawn_ball(egg_type: Constants.EggTypes):
	var ball: Ball = ball_scene.instantiate()

	self.add_child(ball)
	ball.position = Vector2i(randi_range(0 + 100, 920 - 100), 0 - 200)
	ball.apply_impulse(Vector2([-100, 100].pick_random(), 0))
