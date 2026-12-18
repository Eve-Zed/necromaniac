extends Node
class_name Playground

@export() var x:= 30
@export() var y:= 30

var current_grid: CalcGrid
var next_grid: CalcGrid
@onready var tileMap: TileMapLayer = $TileMapLayer

func _ready() -> void:
    current_grid = CalcGrid.new(x, y)
    next_grid = CalcGrid.new(x, y)
    tileMap.clear()

    syncGrids()

func _process(_delta: float) -> void:
    
    simulate()

    var temp := current_grid
    current_grid = next_grid
    next_grid = temp

    syncGrids()

func simulate() -> void:
    for _x in range(x):
        for _y in range(y):
            var current_alive := current_grid.cells[_x * y + _y].alive
            
            var liveNeighbours := current_grid.getLiveNeighbours(_x, _y)

            if current_alive:
                if liveNeighbours == 2 or liveNeighbours == 3:
                    next_grid.cells[_x * y + _y].alive = true
                else:
                    next_grid.cells[_x * y + _y].alive = false
            else:
                if liveNeighbours == 3:
                    next_grid.cells[_x * y + _y].alive = true
                else:
                    next_grid.cells[_x * y + _y].alive = false

func syncGrids() -> void:
    for _x in range(x):
        for _y in range(y):
            var c := current_grid.cells[_x * y + _y]
            if c.alive != next_grid.cells[_x * y + _y].alive:
                if c.alive:
                    tileMap.set_cell(Vector2i(_x, _y), 0, Vector2i(1, 1))
                else:
                    tileMap.set_cell(Vector2i(_x, _y), 0, Vector2i(0, 1))
