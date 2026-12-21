extends Node
class_name Simulation

@export() var x:= 30
@export() var y:= 30

var current_grid: CalcGrid
var next_grid: CalcGrid
@onready var tile_map: TileMapLayer = $TileMapLayer

var cells_to_update := PackedInt32Array()

var calculation_list := PackedInt32Array()
var next_calculation_list := PackedInt32Array()

var calculation_flags := PackedByteArray()

func _ready() -> void:
	current_grid = CalcGrid.new(x, y)
	next_grid = CalcGrid.new(x, y)
	tile_map.clear()
	
	calculation_flags.resize(x * y)

	_initialize_simulation()

func _process(_delta: float) -> void:
	
	cells_to_update.clear()
	
	for idx in calculation_list:
		calculation_flags[idx] = 0
	
	simulate()

	var temp_list := next_calculation_list
	next_calculation_list = calculation_list
	calculation_list = temp_list
	
	next_calculation_list.clear()

	var temp := current_grid
	current_grid = next_grid
	next_grid = temp

	render_grid()

func _initialize_simulation() -> void:
	for _x in range(x):
		for _y in range(y):
			var index := _x * y + _y
			var c_alive := current_grid.cells[index].alive
			if c_alive:
				tile_map.set_cell(Vector2i(_x, _y), 0, Vector2i(1, 1))
				_add_to_calculation_list(index, true)
			else:
				tile_map.set_cell(Vector2i(_x, _y), 0, Vector2i(0, 1))

func _add_to_calculation_list(index: int, add_to_current: bool = false) -> void:
	if calculation_flags[index] == 0:
		calculation_flags[index] = 1
		if add_to_current:
			calculation_list.append(index)
		else:
			next_calculation_list.append(index)
	
	var pos := index * 8

	for offset in range(8):
		var n_index := current_grid.neighbour_indices[pos+offset]

		if n_index == -1:
			continue
		
		if calculation_flags[n_index] == 0:
			calculation_flags[n_index] = 1
			if add_to_current:
				calculation_list.append(n_index)
			else:
				next_calculation_list.append(n_index)

func _apply_ruleset(index: int) -> void:
	var current_alive := current_grid.cells[index].alive	
	var live_neighbours := current_grid.get_live_neighbours(index)
	
	if current_alive:
			if live_neighbours == 2 or live_neighbours == 3:
				next_grid.cells[index].alive = true
				_add_to_calculation_list(index)
			else:
				next_grid.cells[index].alive = false
	else:
		if live_neighbours == 3:
			next_grid.cells[index].alive = true
			_add_to_calculation_list(index)
		else:
			next_grid.cells[index].alive = false
			
	if current_alive != next_grid.cells[index].alive:
		cells_to_update.append(index)

func simulate() -> void:
	for index in calculation_list:
		_apply_ruleset(index)
			
	for index in calculation_list:
		current_grid.cells[index].alive = next_grid.cells[index].alive

func render_grid() -> void:
	for idx in cells_to_update:
		@warning_ignore("integer_division")
		var _x := idx / y
		var _y := idx % y
		var c_alive := current_grid.cells[idx].alive
		if c_alive:
			tile_map.set_cell(Vector2i(_x, _y), 0, Vector2i(1, 1))
		else:
			tile_map.set_cell(Vector2i(_x, _y), 0, Vector2i(0, 1))
