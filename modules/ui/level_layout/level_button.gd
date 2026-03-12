class_name LevelButton
extends CustomButton

@export var star_full: Texture
@export var star_empty: Texture
@export_group("Nodes")
@export var star_1: TextureRect
@export var star_2: TextureRect
@export var star_3: TextureRect
var _stars: Array[TextureRect]


func _ready() -> void:
	super()
	_stars = [star_1, star_2, star_3]
	star_1.texture = star_empty
	star_2.texture = star_empty
	star_3.texture = star_empty


func set_stars(stars_count: int):
	for i in clampi(stars_count, 0, 3):
		_stars[i].texture = star_full
