
@tool
extends EditorPlugin

var maze: Maze


func _handles(object: Object) -> bool:
	return object is Maze


func _edit(object: Object) -> void:
	maze = object as Maze


func _forward_canvas_gui_input(event: InputEvent) -> bool:
	return false
