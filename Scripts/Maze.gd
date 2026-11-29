
@tool
class_name Maze
extends Node2D


@export var grid_width: int = 10:
	set(value):
		grid_width = maxi(1, value)
		queue_redraw()

@export var grid_height: int = 10:
	set(value):
		grid_height = maxi(1, value)
		queue_redraw()

@export var CELLSIZE: int = 48:
	set(value):
		CELLSIZE = maxi(1, value)
		queue_redraw()

@export var walls: Array[Wall]




func _ready() -> void:
	queue_redraw()


func has_wall(a: Vector2i, b: Vector2i) -> bool:
	print(a, b)
	for wall in walls:
		if (wall.from_cell == a and wall.to_cell == b) \
		or (wall.from_cell == b and wall.to_cell == a):
			return true
	return false

func is_inside(cell: Vector2i) -> bool:
	return (
		cell.x >= 0 and cell.x < grid_width
		and cell.y >= 0 and cell.y < grid_height)

func can_move(from_cell: Vector2i, to_cell: Vector2i) -> bool:
	if not is_inside(from_cell) or not is_inside(to_cell):
		return false

	if abs(to_cell.x - from_cell.x) + abs(to_cell.y - from_cell.y) != 1:
		return false

	return not has_wall(from_cell, to_cell)

func draw_walls() -> void:
	var size := float(CELLSIZE)

	for wall in walls:
		if wall == null:
			continue

		var a := Vector2(wall.from_cell)
		var b := Vector2(wall.to_cell)
		var difference := b - a

		# Stred hranice medzi polickami
		var center := (a + b + Vector2.ONE) * size / 2.0

		if abs(difference.x) == 1.0 and difference.y == 0.0:
			# Vertikalna stena
			draw_line(
				center + Vector2(0, -size / 2.0),
				center + Vector2(0, size / 2.0),
				Color.ORANGE,
				5.0
			)

		elif abs(difference.y) == 1.0 and difference.x == 0.0:
			# Horizontalna stena
			draw_line(
				center + Vector2(-size / 2.0, 0),
				center + Vector2(size / 2.0, 0),
				Color.ORANGE,
				5.0
			)

func _draw() -> void:
	var size = float(CELLSIZE)
	draw_rect(
	Rect2(Vector2.ZERO, Vector2(grid_width, grid_height) * CELLSIZE),
	Color.ORANGE,
	false,
	5.0
	)
	# Mriezka
	for x in range(grid_width + 1):
		draw_line(
			Vector2(x * size, 0),
			Vector2(x * size, grid_height * size),
			Color(0.35, 0.35, 0.35),
			1.0
		)

	for y in range(grid_height + 1):
		draw_line(
			Vector2(0, y * size),
			Vector2(grid_width * size, y * size),
			Color(0.35, 0.35, 0.35),
			1.0
		)
	draw_walls()

	
