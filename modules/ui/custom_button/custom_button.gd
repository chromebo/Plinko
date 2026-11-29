class_name CustomButton
extends PanelContainer

signal pressed
signal toggled

@export var normal_texture: Texture2D
@export var pressed_texture: Texture2D
@export var toggle_mode: bool
@export_group("Nodes")
@export var bg: TextureRect
@export var button: Button
@export var inside_content_container: Control
@export var label: Label
@export var icon: TextureRect

@export var sound_link: SoundLink

var _tween: Tween


func _ready() -> void:
	if !toggle_mode:
		button.pressed.connect(pressed.emit)
		button.button_down.connect(_on_button_down)
		button.button_up.connect(_on_button_up)
	else:
		button.toggled.connect(_on_button_toggled)
		button.toggle_mode = true
	button.mouse_entered.connect(_on_mouse_entered)
	button.mouse_exited.connect(_on_mouse_exited)


func set_disabled(_bool: bool):
	if _bool:
		button.disabled = true
		self.process_mode = Node.PROCESS_MODE_DISABLED
		self.modulate = Color.DARK_GRAY
	else:
		button.disabled = false
		self.process_mode = Node.PROCESS_MODE_INHERIT
		self.modulate = Color.WHITE


func set_text(text: String):
	label.text = text


func set_icon(texture: Texture2D, is_hide_label: bool):
	icon.texture = texture
	inside_content_container.visible = !is_hide_label


func _on_button_down():
	_tween = Utils.reset_tween(self, _tween)
	_tween.tween_property(self, "scale", Vector2(0.9, 0.9), 0.1)
	if normal_texture == null:
		return
	bg.texture = pressed_texture


func _on_button_up():
	sound_link.play(Constants.Sound.BUTTON_CLICK)
	_tween = Utils.reset_tween(self, _tween)
	_tween.tween_property(self, "scale", Vector2(1, 1), 0.1)
	if normal_texture == null:
		return
	bg.texture = normal_texture


func _on_mouse_entered():
	if button.disabled:
		return
	sound_link.play(Constants.Sound.BUTTON_FOCUSED)
	_tween = Utils.reset_tween(self, _tween)
	_tween.tween_property(self, "scale", Vector2(1.1, 1.1), 0.1)
	_tween.tween_property(self, "modulate", Color(1.2, 1.2, 1.2, 1), 0.1)


func _on_mouse_exited():
	if button.disabled:
		return
	_tween = Utils.reset_tween(self, _tween)
	_tween.tween_property(self, "scale", Vector2(1, 1), 0.1)
	_tween.tween_property(self, "modulate", Color(1, 1, 1, 1), 0.1)


func _on_button_toggled(toggled_on: bool):
	sound_link.play(Constants.Sound.BUTTON_CLICK)
	if toggled_on:
		_on_button_down()
	else:
		_on_button_up()
	toggled.emit(toggled_on)
