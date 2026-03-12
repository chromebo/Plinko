extends MarginContainer

@export var balls_counter: Label
@export var points_counter: Label
@export var game_stats: GameStatsLink


func _ready() -> void:
	game_stats.data_changed.connect(_on_game_stats_changed)


func _on_game_stats_changed():
	balls_counter.text = str(game_stats.balls_collected)
	points_counter.text = str(game_stats.points)
