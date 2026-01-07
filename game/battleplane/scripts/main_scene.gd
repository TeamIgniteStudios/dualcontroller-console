extends Node

@onready var player1window = $"Window 1"
@onready var player2window = $"Window 2"

func _ready():
	player1window.world_2d = get_window().world_2d
	player2window.world_2d = get_window().world_2d
