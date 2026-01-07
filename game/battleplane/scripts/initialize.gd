extends Node

@export_file("*.tscn") var scene = "res://scenes/initialize.tscn"

func _ready():
	get_tree().change_scene_to_file(scene)
