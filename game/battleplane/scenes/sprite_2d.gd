extends Sprite2D

func _input(event):
	if event.is_action_pressed("ui_accept"):
		self.rotation_degrees += 90
