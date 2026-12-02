extends Node2D
class_name Robot


@export var start_cell:Vector2i = Vector2i(3, 3)
var cell: Vector2i
var CELL_SIZE:int = 0
var target_position:Vector2 = Vector2(cell.x * CELL_SIZE + CELL_SIZE / 2, cell.y * CELL_SIZE + CELL_SIZE / 2)
var forward_vector: Vector2i = Vector2i.DOWN
@export var flag: Flag

@export var speed:float = 200

signal victory

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	cell= start_cell


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	position = position.move_toward(target_position, speed * delta)
	if (cell == flag.cell):
		flag.disable()
		emit_signal("victory")

func _move_forward() -> void:
	var maze:Maze = get_parent()
	var new_cell = cell + forward_vector
	if (new_cell.x < 0 or new_cell.y < 0):
		return
	if (maze.has_wall(cell, new_cell) or maze.has_wall(new_cell, cell)):
			return
	target_position += Vector2(forward_vector) * CELL_SIZE
	cell += forward_vector

func _rotate(angle: float) -> void:
	var angle_rad = angle * (PI/180)
	rotate(angle_rad)
	forward_vector = Vector2(forward_vector).rotated(angle_rad)
	forward_vector = Vector2i(forward_vector)

func restart() -> void:
	cell = start_cell
	_change_pos()
	forward_vector = Vector2i.DOWN
	rotation_degrees = 0

func _on_maze_area_resized() -> void:
	CELL_SIZE = get_parent().CELLSIZE
	_change_pos()


func execute_command(command: String) -> void:
	match command:
		"dopredu":
			_move_forward()
		"dolava":
			_rotate(-90)
		"doprava":
			_rotate(90)


func _change_pos() -> void:
	position = CELL_SIZE * cell
	position.x += CELL_SIZE / 2
	position.y += CELL_SIZE / 2
	target_position = Vector2(cell.x * CELL_SIZE + CELL_SIZE / 2, cell.y * CELL_SIZE + CELL_SIZE / 2)
