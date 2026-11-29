extends HBoxContainer

@export_group("Nodes")
@export var investment_pgbar: BuffProgressBar
@export var invulnerable_pgbar: BuffProgressBar
@export var speed_pgbar: BuffProgressBar
@export var time_pgbar: BuffProgressBar
@export_group("Links")
@export var game_stats: GameStatsLink
@export var game_settings: GameSettingsLink


func _ready() -> void:
	investment_pgbar.visible = false
	invulnerable_pgbar.visible = false
	speed_pgbar.visible = false
	time_pgbar.visible = false

	game_stats.investment_activated.connect(_on_investment_activated)
	game_stats.time_activated.connect(_on_time_activated)
	game_stats.speed_activated.connect(_on_speed_activated)
	game_stats.invulnerable_activated.connect(_on_invulnerable_activated)
	game_settings.field_cleared.connect(_on_field_cleared)


func _on_investment_activated():
	investment_pgbar.start(Constants.INVESTMENT_DURATION)


func _on_time_activated():
	time_pgbar.start(Constants.TIME_DURATION)


func _on_speed_activated():
	speed_pgbar.start(Constants.SPEED_DURATION)


func _on_invulnerable_activated():
	invulnerable_pgbar.start(Constants.INVULNERABLE_DURATION)


func _on_field_cleared():
	investment_pgbar.visible = false
	invulnerable_pgbar.visible = false
	speed_pgbar.visible = false
	time_pgbar.visible = false
