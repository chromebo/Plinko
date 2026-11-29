class_name Portal
extends Area2D

@export var is_work_with_pins: bool
@export var is_work_with_balls: bool
@export var linked_portal: Portal
var _recently_outed: Array
var _width: int = 100


func _ready() -> void:
	self.body_entered.connect(_on_body_entered)
	self.body_exited.connect(_on_body_exited)


func _on_body_entered(body: Node2D):
	if is_work_with_balls and body is Ball:
		_ball_teleport(body)

	if is_work_with_pins and body is Pin:
		_pin_teleport(body)


func _pin_teleport(node: Pin):
	var in_portal_direction: Vector2 = node.linear_velocity.normalized()
	var raycast := RayCast2D.new()
	raycast.collide_with_bodies = false
	raycast.collide_with_areas = true
	self.add_child(raycast)
	raycast.global_position = node.global_position
	raycast.target_position = in_portal_direction.rotated(deg_to_rad(180)) * 3000
	raycast.set_collision_mask_value(1, false)
	raycast.set_collision_mask_value(5, true)
	await get_tree().physics_frame
	await get_tree().physics_frame
	await get_tree().physics_frame
	await get_tree().physics_frame

	if !raycast.is_colliding():
		return

	if raycast.get_collider() is Portal and raycast.get_collider() != self:
		node.global_position = raycast.get_collision_point()

	raycast.queue_free()


func _ball_teleport(ball: Ball):
	if ball in _recently_outed:
		return

	var offset: Vector2 = ball.global_position - self.global_position
	ball.global_position = linked_portal.global_position + offset
	ball.global_position.x += (
		_width if ball.global_position.x < linked_portal.global_position.x else -_width
	)
	linked_portal.add_in_recently(ball)


func add_in_recently(node: Node2D):
	_recently_outed.append(node)


func _on_body_exited(body: Node2D):
	if body in _recently_outed:
		_recently_outed.erase(body)
