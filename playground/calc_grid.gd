extends RefCounted
class_name CalcGrid

const NEIGHBOUR_OFFSETS := [
	Vector2i(-1, 1),
	Vector2i(-1, 0),
	Vector2i(-1, 1),
	Vector2i(0, -1),
	Vector2i(0, 1),
	Vector2i(1, -1),
	Vector2i(1, 0),
	Vector2i(1, 1)
]

var x: int
var y: int

var cells: Array[Cell]

func _init(_x: int = 1, _y: int = 1, _cells: Array[Cell] = []) -> void:
	x = _x
	y = _y

	if _cells.is_empty():
		for i in range(0,x*y):
			if i%2 == 0:
				cells.append(Cell.new())
			else:
				cells.append(Cell.new(true))
	else:
		cells = _cells

func getLiveNeighbours(_x: int, _y: int) -> int:
	var liveNeighbours := 0

	for idx in NEIGHBOUR_OFFSETS:
		var n_x = _x + idx.x
		var n_y = _y + idx.y

		if n_x < 0 or n_y < 0 or n_x >= x or n_y >= y:
			continue

		if cells[n_x * y + n_y].alive:
			liveNeighbours += 1

	return liveNeighbours
