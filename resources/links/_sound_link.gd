class_name SoundLink
extends Resource

signal sound_played(sound_id: Constants.Sound)
signal music_played(music_id: Constants.Music)
signal music_stopped


func play(sound_id: Constants.Sound):
	sound_played.emit(sound_id)


func play_music(music_id: Constants.Music):
	music_played.emit(music_id)


func stop_music():
	music_stopped.emit()
