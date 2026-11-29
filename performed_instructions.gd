extends TextEdit


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_forward_pressed() -> void:
	text += "dopredu\n"


func _on_left_pressed() -> void:
	text += "dolava\n"


func _on_right_pressed() -> void:
	text += "doprava\n"
