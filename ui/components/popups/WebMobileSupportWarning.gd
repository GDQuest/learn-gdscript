class_name WebMobileSupportWarningPopup
extends Node

@onready var _close_button: Button = %CloseButton
@onready var _color_rect: ColorRect = %ColorRect
@onready var _center_container: CenterContainer = %CenterContainer

# We only want to show this pop-up once per session.
static var _has_already_been_shown := false


func _ready() -> void:
	_close_button.pressed.connect(hide)


func hide() -> void:
	_color_rect.hide()
	_center_container.hide()


func show() -> void:
	if _has_already_been_shown:
		return

	_has_already_been_shown = true
	_color_rect.show()
	_center_container.show()
