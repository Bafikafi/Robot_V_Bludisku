
extends Node2D
class_name Flag


@export var cell: Vector2i = Vector2i(1, 1)


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var maze:Maze = get_parent()
	var cellSize = maze.CELLSIZE
	position = (cell + Vector2i.ONE) * cellSize - Vector2i.ONE * cellSize / 2


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
func disable() -> void:
	var sprite: Sprite2D = get_child(0)
	sprite.visible = false



func reset() -> void:
	var sprite: Sprite2D = get_child(0)
	sprite.visible = true

func reposition(pos: Vector2i) -> void:
	cell = pos
	var maze:Maze = get_parent()
	var cellSize = maze.CELLSIZE
	position = (cell + Vector2i.ONE) * cellSize - Vector2i.ONE * cell
	
