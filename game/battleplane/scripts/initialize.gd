extends Node

@export_file("*.tscn") var scene = "res://scenes/initialize.tscn"

func _ready():
	ProjectSettings.set_setting("display/window/size/viewport_width", 1)
	ProjectSettings.set_setting("display/window/size/viewport_height", 1)
	get_tree().change_scene_to_file(scene)
