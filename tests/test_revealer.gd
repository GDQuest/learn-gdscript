# Run with godot --headless --path . --script res://tests/test_revealer.gd
extends SceneTree

const RevealerScene := preload("res://ui/components/Revealer.tscn")

var _failed := false


func _initialize() -> void:
	_run.call_deferred()


func _run() -> void:
	var initially_expanded := RevealerScene.instantiate() as Revealer
	initially_expanded.is_expanded = true
	root.add_child(initially_expanded)
	var initial_arrow := initially_expanded.get_node("%Texture2D") as TextureRect
	_check_angle("initial expanded arrow", initial_arrow.rotation_degrees, 90.0)
	initially_expanded.free()

	var revealer := RevealerScene.instantiate() as Revealer
	root.add_child(revealer)
	var arrow := revealer.get_node("%Texture2D") as TextureRect
	_check_angle("initial collapsed arrow", arrow.rotation_degrees, 0.0)
	revealer.is_expanded = true
	var open := revealer._scene_tween
	open.pause()
	open.custom_step(Revealer.ANIMATION_ICON_DURATION / 2.0)
	_check_angle("halfway through opening", arrow.rotation_degrees, 45.0)
	open.custom_step(Revealer.ANIMATION_REVEAL_DURATION)
	_check_angle("fully opened arrow", arrow.rotation_degrees, 90.0)

	revealer.is_expanded = false
	var collapse := revealer._scene_tween
	collapse.pause()
	collapse.custom_step(Revealer.ANIMATION_ICON_DURATION / 2.0)
	_check_angle("halfway through collapse", arrow.rotation_degrees, 45.0)

	revealer.is_expanded = true
	var reverse := revealer._scene_tween
	reverse.pause()
	reverse.custom_step(0.0)
	_check_angle("opening again starts at the interrupted angle", arrow.rotation_degrees, 45.0)
	reverse.custom_step(Revealer.ANIMATION_REVEAL_DURATION)
	_check_angle("expanded arrow", arrow.rotation_degrees, 90.0)

	revealer.is_expanded = false
	var close := revealer._scene_tween
	close.pause()
	close.custom_step(Revealer.ANIMATION_REVEAL_DURATION)
	_check_angle("collapsed arrow", arrow.rotation_degrees, 0.0)

	revealer.free()
	if not _failed:
		print("PASS: revealer arrow opens, collapses, and reverses in place")
	quit(1 if _failed else 0)


func _check_angle(label: String, actual: float, expected: float) -> void:
	if is_equal_approx(actual, expected):
		return
	_failed = true
	push_error("%s: got %.3f°, expected %.3f°" % [label, actual, expected])
