extends TextEdit

signal execute_command(command: String)
var is_running := false
@export var robot:Robot
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_perform_pressed() -> void:
	if is_running:
		return

	is_running = true

	var commands := text.split("\n")

	for command in commands:
		command = command.strip_edges().to_lower()

		if command.is_empty():
			continue

		match command:
			"dopredu", "dolava", "doprava":
				execute_command.emit(command)
				await get_tree().create_timer(0.5).timeout

			_:
				push_warning("Unknown command: " + command)

	is_running = false
