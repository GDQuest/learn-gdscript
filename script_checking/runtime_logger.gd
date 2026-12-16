## Attaches to Godot's logger to catch runtime errors, to be run only while running students' code.
## The purpose is to catch errors that aren't found by static analysis, like indexing into a variant
## array replaced by an integer by the student.
class_name RuntimeLogger
extends Logger


var errors: Array[Array] = []
var _bound := false


func bind() -> void:
	if not _bound:
		OS.add_logger(self)
		_bound = true


func release() -> void:
	if _bound:
		OS.remove_logger(self)
		_bound = false


func _log_error(_function: String, file: String, line: int, code: String, _rationale: String, _editor_notify: bool, error_type: int, _script_backtraces: Array[ScriptBacktrace]) -> void:
	errors.append([code, file, line, 0, error_type])


## If there are no runtime errors, returns false.
## Otherwise, outputs all errors to MessageBus, returns true, and clears error buffer.
func flush_errors() -> bool:
	if not errors:
		return false
	for error_parameters in errors:
		MessageBus.print_error.callv(error_parameters)
	errors.clear()
	return true
