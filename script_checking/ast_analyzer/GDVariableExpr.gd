class_name GDVariableExpr
extends GDExpr


var _identifier: GDIdentifierExpr
var _assignment: GDExpr


func _init(variable_identifier: GDIdentifierExpr, variable_assignment: GDExpr = null) -> void:
	_identifier = variable_identifier
	_assignment = variable_assignment


func matches(node: GDNode) -> bool:
	if node.get_type() != GDNode.VARIABLE:
		return false
	var var_node := node as GDVariableNode
	var variable_identifier := var_node.get_identifier()
	if not _identifier.matches(variable_identifier):
		return false
	var variable_initializer := var_node.get_initializer()
	if not _assignment or not _assignment.matches(variable_initializer):
		return false
	return true
