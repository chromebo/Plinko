class_name Bomb
extends Ball

@export var explode_period_start: float = 0
@export var explode_period_end: float = 5
@export var explode_area: Area2D
@export var anim_player: AnimatedSprite2D
@export var text_rect: TextureRect
@export var sound_link: SoundLink


func _ready() -> void:
	explode_area.monitoring = true
	var timer := Timer.new()
	timer.wait_time = randf_range(explode_period_start, explode_period_end)
	timer.autostart = true
	timer.one_shot = true
	timer.timeout.connect(_on_timeout)
	self.add_child(timer)


func _on_timeout():
	text_rect.self_modulate.a = 0

	for node in explode_area.get_overlapping_bodies():
		if node is Pin:
			node.queue_free()

	sound_link.play(Constants.Sound.BOOM)
	anim_player.play("default")
	anim_player.animation_finished.connect(func(): self.queue_free())
