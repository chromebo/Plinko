class_name InputLink
extends Resource

signal data_changed

var dir: int = 0


func change(new_dir: int):
	dir = new_dir
	data_changed.emit()
