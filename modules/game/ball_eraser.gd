class_name BallEraser
extends Area2D

signal ball_erased


func _ready() -> void:
	body_entered.connect(_on_body_entered)


func _on_body_entered(body: Node2D):
	if body is Ball:
		body.queue_free()
		ball_erased.emit()

	if body is Junk:
		body.queue_free()
