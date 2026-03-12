@warning_ignore_start("unused_signal")
class_name FadeLink
extends Resource

# for other nodes callback
signal fade_appeared
# for fade node
signal fade_started


func fade():
	fade_started.emit()
