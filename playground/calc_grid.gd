extends RefCounted
class_name CalcGrid

var x: int
var y: int

var cells: Array[Cell]

var neighbour_indices: PackedInt32Array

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

	_precalculate_neighbours()

func _precalculate_neighbours():
	neighbour_indices.resize(x * y * 8)

	for cell_x in range(x):
		for cell_y in range(y):
			var offset := (cell_x * y + cell_y) * 8
			var pos := 0

			for off_x in range(-1, 2):
				for off_y in range(-1, 2):
					if off_x == 0 and off_y == 0:
						continue

					var _x := cell_x + off_x
					var _y := cell_y + off_y

					if _x < 0 or _y < 0 or _x >= x or _y >= y:
						neighbour_indices[offset + pos] = -1
					else:
						neighbour_indices[offset + pos] = _x * y + _y

					pos += 1

func get_live_neighbours(_x: int, _y: int) -> int:
	var liveNeighbours := 0

	var index := _x * y + _y
	var pos := index * 8

	for offset in range(8):
		var n_index := neighbour_indices[pos+offset]

		if n_index == -1:
			continue
		
		if cells[n_index].alive:
			liveNeighbours += 1

	return liveNeighbours
