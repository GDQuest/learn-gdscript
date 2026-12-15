class_name GDWhileExpr
extends GDExpr


var _loop_condition: GDExpr
var _body: GDExpr


func _init(loop_condition: GDExpr = null, body: GDSuiteExpr = null) -> void:
	_loop_condition = loop_condition
	_body = body


func matches(node: GDNode) -> bool:
	if node.get_type() != GDNode.WHILE:
		return false
	var while_node := node as GDWhileNode
	if (
		(_loop_condition and not _loop_condition.matches(while_node.get_condition())) or
		(_body and not _body.matches(while_node.get_loop()))
	):
		return false
	return true
