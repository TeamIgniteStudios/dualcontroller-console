extends Node2D

@onready var player1window = $"Window 1"
@onready var player2window = $"Window 2"
@onready var player1camera = $"Window 1/Camera2D"
@onready var player2camera = $"Window 2/Camera2D"
@export var player_1_inital_camera_position: Vector2
@export var player_2_inital_camera_position: Vector2

func _ready():
	player1window.world_2d = get_window().world_2d
	player2window.world_2d = get_window().world_2d
	ProjectSettings.set_setting("display/window/size/viewport_width", 1)
	ProjectSettings.set_setting("display/window/size/viewport_height", 1)
	gameIntro()

func gameIntro():
	for i in 121:
		var animationProgress = ease(i/120.0, 0.25)
		player1camera.position = player_1_inital_camera_position - Vector2(0, (1-animationProgress)*player_1_inital_camera_position.y*2)
		player2camera.position = player_2_inital_camera_position - Vector2(0, (1-animationProgress)*player_2_inital_camera_position.y*2)
		await get_tree().create_timer(0.01).timeout
