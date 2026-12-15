extends PracticeTester


static var REGEX_VALID_PROCESS := RegEx.create_from_string(r"func\s+_process\([^:\)]+(?:\s*:\s*[^\)]+)?\)\s*(?:->\s*[^:]+)?:")
var robot: Node2D
var has_angular_speed_prop := false


func _prepare():
	robot = _scene_root_viewport.get_child(0)
	has_angular_speed_prop = false
	for property in robot.get_property_list():
		if property.name == "angular_speed":
			has_angular_speed_prop = true
			break


func _define(checks: Array[Check]) -> void:
	checks.append(Check.new(tr("Angular Speed Variable Is Script Wide"), tr(""), test_angular_speed_variable_is_script_wide))
	checks.append(Check.new(tr("Angular Speed Has Value Of 4"), tr(""), test_angular_speed_has_value_of_4))
	checks.append(Check.new(tr("Angular Speed Is Used In Process Function"), tr(""), test_angular_speed_is_used_in_process_function))


func _prevalidate(invalid_errors: Array[String]) -> bool:
	print(_slice.current_text)
	var result := REGEX_VALID_PROCESS.search(_slice.current_text)
	if REGEX_VALID_PROCESS.search(_slice.current_text) == null:
		invalid_errors.append(tr("func _process requires one parameter: delta. Did you remove it?"))
		return false
	
	return true


func test_angular_speed_variable_is_script_wide() -> String:
	if not has_angular_speed_prop:
		return tr("The angular_speed isn't script-wide. Did you define it outside of the function?")
	return ""


func test_angular_speed_has_value_of_4() -> String:
	if not has_angular_speed_prop:
		return tr("The angular speed variable doesn't exist or isn't script-wide. Make it script-wide first.")
	var angular_speed_value = robot.get("angular_speed")
	if angular_speed_value == 4:
		return ""
	return tr("Angular speed variable's value is %s; It should be 4.") % angular_speed_value


func test_angular_speed_is_used_in_process_function() -> String:
	var process := _analyzer.get_function_named("_process")
	if not process:
		return tr("The '_process(delta)' function is missing; did you remove it?")
	
	if not GDExpr.suite(
		GDExpr.function_call(
			"rotate",
			GDExpr.multiply(
				GDExpr.identifier("angular_speed"),
				GDExpr.identifier("delta")
			)
		)
	).matches(process):
		return tr("The rotate() call must multiply angular_speed by delta (e.g. rotate(angular_speed * delta)).")
	
	return ""
