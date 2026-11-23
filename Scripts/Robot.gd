extends Node2D


@export var cell:Vector2 = Vector2(3, 3)
var CELL_SIZE:int = 0
var target_position:Vector2 = Vector2(cell.x * CELL_SIZE + CELL_SIZE / 2, cell.y * CELL_SIZE + CELL_SIZE / 2)
var forward_vector: Vector2 = Vector2(0, -1)

@export var speed:float = 200
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	position = position.move_toward(target_position, speed * delta)

func _move_forward() -> void:
	target_position += forward_vector * CELL_SIZE

func _rotate(angle: float) -> void:
	var angle_rad = angle * (PI/180)
	rotate(angle_rad)
	forward_vector = forward_vector.rotated(angle_rad)


func _on_maze_area_resized() -> void:
	CELL_SIZE = get_parent().CELLSIZE
	position = CELL_SIZE * cell
	position.x += CELL_SIZE / 2
	position.y += CELL_SIZE / 2
	target_position = Vector2(cell.x * CELL_SIZE + CELL_SIZE / 2, cell.y * CELL_SIZE + CELL_SIZE / 2)
