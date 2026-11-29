extends Node

const SOUND_PLAYER_COUNT := 5

@export var sound_id_to_sound_stream: Dictionary[Constants.Sound, AudioStream]
@export var music_id_to_sound_stream: Dictionary[Constants.Music, AudioStream]
@export_group("Nodes")
@export var music_player: AudioStreamPlayer
@export var sound_container: Node
@export var oneshot_container: Node
@export var egg_collide_player: AudioStreamPlayer
@export var egg_collect_player: AudioStreamPlayer
@export var button_click_player: AudioStreamPlayer
@export var button_focused_player: AudioStreamPlayer
@export var cow_collide_player: AudioStreamPlayer

@export var sound_link: SoundLink

var sound_player: Array[AudioStreamPlayer]
var _tween: Tween


func _ready() -> void:
	sound_link.sound_played.connect(play_sound)
	sound_link.music_played.connect(play_music)
	sound_link.music_stopped.connect(_on_music_stopped)
	music_player.finished.connect(_on_music_finished)


func play_sound(sound_id: Constants.Sound):
	match sound_id:
		Constants.Sound.EGG_COLLIDE:
			egg_collide_player.play()
		Constants.Sound.EGG_COLLECTED:
			egg_collect_player.play()
		Constants.Sound.BUTTON_CLICK:
			button_click_player.play()
		Constants.Sound.BUTTON_FOCUSED:
			button_focused_player.play()
		Constants.Sound.COW_COLLIDE:
			cow_collide_player.play()
		_:
			create_oneshot_player(sound_id)


func create_oneshot_player(sound_id: Constants.Sound):
	var player := AudioStreamPlayer.new()
	player.stream = sound_id_to_sound_stream[sound_id]
	player.finished.connect((func(node: Node): node.queue_free()).bind(player))
	player.bus = "Sound"
	oneshot_container.add_child(player)
	player.play()


func play_music(music_id: Constants.Music):
	_tween = Utils.reset_tween(self, _tween)
	_tween.tween_property(music_player, "volume_linear", 0, 1.0)
	_tween.tween_property(music_player, "stream", music_id_to_sound_stream[music_id], 0.0)
	_tween.tween_property(music_player, "volume_linear", 1, 1.0)
	_tween.tween_callback(music_player.play)


func _on_music_finished():
	_tween = Utils.reset_tween(self, _tween)
	_tween.tween_callback(music_player.play)
	_tween.tween_property(music_player, "volume_linear", 1, 2.0).from(0)


func _on_music_stopped():
	_tween = Utils.reset_tween(self, _tween)
	_tween.tween_property(music_player, "volume_linear", 0, 0.5)
	_tween.tween_callback(music_player.stop)
