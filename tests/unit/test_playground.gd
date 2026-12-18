extends GutTest

const PlaygroundScript = preload("res://playground/playground.gd")
var playground

const CalcGridScript = preload("res://playground/calc_grid.gd")
var calcGrid

func before_each():
	playground = autofree(PlaygroundScript.new())
	calcGrid = autofree(CalcGridScript.new())

func test_get_live_neighbours():
	var test_cells : Array[Cell] = [
		Cell.new(1), Cell.new(1), Cell.new(1),
		Cell.new(1), Cell.new(0), Cell.new(1),
		Cell.new(1), Cell.new(1) ,Cell.new(1)]
	
	calcGrid = CalcGrid.new(3,3)
	calcGrid.cells = test_cells

	var live_neighbours = calcGrid.get_live_neighbours(1, 1)

	assert_eq(live_neighbours,8,"there are 8 live neighbours for the cell at (1, 1)")

	live_neighbours = calcGrid.get_live_neighbours(0, 0)

	assert_eq(live_neighbours,2,"there are 2 live neighbours for the cell at (0, 0)")
