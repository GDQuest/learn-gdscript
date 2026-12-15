extends PracticeTester

static var REGEX_VALID_PROCESS := RegEx.create_from_string(r"^func\s+_process\([^:\)]+(?:\s*:\s*[^\)]+)?\)\s*(?:->\s*[^:]+)?:")

var robot: Node2D
var lines: PackedStringArray


func _prepare() -> void:
	robot = _scene_root_viewport.get_child(0).get_node("Robot")
	for line in _slice.current_text.split("\n"):
		line = line.strip_edges().replace(" ", "")
		if not line.is_empty():
			lines.push_back(line)


func _prevalidate(invalid_errors: Array[String]) -> bool:
	if REGEX_VALID_PROCESS.search(_slice.current_text) == null:
		invalid_errors.append(tr("func _process requires one parameter: delta. Did you remove it?"))
		return false
	
	return true


func _define(checks: Array[Check]) -> void:
	checks.append(Check.new(tr("Character Is Moving In A Circle Clockwise"), tr(""), test_character_is_moving_in_a_circle_clockwise))


func test_character_is_moving_in_a_circle_clockwise() -> String:
	if not matches_code_line(["rotate(*)"]):
		return tr("Did you use rotate() to make the sprite rotate?")
	elif not matches_code_line(["move_local_x(*)"]):
		return tr("Did you use move_local_x() to make the sprite move locally?")

	if robot.rotation < 0.0:
		return tr("The robot is turning in the wrong direction!")
	elif is_equal_approx(robot.position.x, 300.0):
		return tr("The character didn't move as expected.")
	return ""
