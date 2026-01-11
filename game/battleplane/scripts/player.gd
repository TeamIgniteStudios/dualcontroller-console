extends Node

# Get the nodes as variables
@onready var grid = $Grid

# Initialize variables with values that fluctuate or are different for each player
var current_z_layer = 0
@export_enum("1", "2") var player: String
var selection = Vector2i(0, 0)

# Initialize variables with static values that are the same for both players
var ui_type = 0
@export var top_left = Vector2i(-5, -5)
@export var bottom_right = Vector2i(4, 4)
@onready var x_range = range(top_left.x, bottom_right.x+1)
@onready var y_range = range(top_left.y, bottom_right.y+1)

func _ready():
	for x in x_range:
		for y in y_range:
			grid.set_cell(Vector2i(x, y), ui_type, Vector2i(0, 0))
	grid.set_cell(selection, ui_type, Vector2i(1, 0))

var previousDirection = Vector2i(0, 0)
func _input(event):
	var stickMovement = Input.get_vector(player+"stickLeft", player+"stickRight", player+"stickUp", player+"stickDown")
	var movementDirection = Vector2i(round(stickMovement.x), round(stickMovement.y))
	
	if (not movementDirection == previousDirection) and event.is_pressed():
		grid.set_cell(selection, ui_type, Vector2i(0, 0))
		selection = selection + movementDirection - previousDirection
		if (selection.x < top_left.x or selection.x > bottom_right.x) or (selection.y < top_left.y or selection.y > bottom_right.y):
			selection = selection - movementDirection
		grid.set_cell(selection, ui_type, Vector2i(1, 0))
		print("Player "+player+" has moved in the direction of "+str(movementDirection)+" and is now at "+str(selection))
	
	previousDirection = movementDirection
