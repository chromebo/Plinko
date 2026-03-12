extends Control

@export var game_stats: GameStatsLink


func _ready() -> void:
	game_stats.ball_collected.connect(_on_ball_collected)


func _on_ball_collected():
	var points_gained: PointsGainedLabel = PointsGainedLabel.create(
		game_stats.last_ball_type, game_stats.last_ball_points
	)
	add_child(points_gained)
	points_gained.position = game_stats.last_ball_position
	points_gained.start_tween()
