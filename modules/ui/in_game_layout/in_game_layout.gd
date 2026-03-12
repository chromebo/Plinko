extends Control

@export var hp_texture_full: Texture
@export var hp_texture_empty: Texture

@export_group("Nodes")
@export var pause_button: CustomButton
@export var pause_layout: PauseLayout
@export var hp_container: Container
@export var hit_fade: ColorRect

@export_group("Links")
@export var game_stats: GameStatsLink
@export var game_settings: GameSettingsLink
@export var sound_link: SoundLink

var _cached_hp: int
var _tween: Tween


func _ready() -> void:
	pause_button.pressed.connect(func(): pause_layout.visible = true)
	game_stats.hp_changed.connect(_on_hp_changed)
	game_settings.level_loaded.connect(_on_level_loaded)


func _on_hp_changed():
	if _cached_hp > game_stats.hp:
		var text_rect = hp_container.get_children()[clampi(
			game_stats.hp,
			0,
			SaveLoader.current_save.upgrades[Constants.BoardUpgrades.HP] + Constants.BASE_HP
		)]
		text_rect.texture = hp_texture_empty

		_cached_hp = game_stats.hp
		start_hit_effect()
	else:
		pass


func start_hit_effect():
	_tween = Utils.reset_tween(self, _tween)
	_tween.tween_property(hit_fade, "modulate:a", 0.5, 0.2)
	_tween.tween_property(hit_fade, "modulate:a", 0, 0.2)


func _on_level_loaded():
	sound_link.play_music(Constants.Music.INGAME)
	hit_fade.modulate.a = 0
	clear_all_children()

	_cached_hp = SaveLoader.current_save.upgrades[Constants.BoardUpgrades.HP] + Constants.BASE_HP

	for i in _cached_hp:
		var text_rect := TextureRect.new()
		text_rect.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
		text_rect.texture = hp_texture_full
		text_rect.custom_minimum_size = Vector2(150, 200)
		hp_container.add_child(text_rect)


func clear_all_children():
	for i in hp_container.get_children():
		i.queue_free()
