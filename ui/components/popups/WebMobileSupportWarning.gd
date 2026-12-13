class_name WebMobileSupportWarningPopup
extends Node

@onready var _close_button: Button = %CloseButton as Button
@onready var _color_rect: ColorRect = %ColorRect as ColorRect
@onready var _center_container: CenterContainer = %CenterContainer as CenterContainer

static var _has_shown := false


func _ready() -> void:
	_close_button.pressed.connect(_on_close_pressed)


func _on_close_pressed() -> void:
	hide()


func hide() -> void:
	_color_rect.hide()
	_center_container.hide()


func show() -> void:
	if _has_shown:
		return
	_has_shown = true
	_color_rect.show()
	_center_container.show()
