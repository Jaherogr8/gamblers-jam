extends Button

func _on_pressed() -> void:
	get_tree().current_scene.change_scene("res://locations/home/home_screen.tscn")

func _on_mouse_entered() -> void:
	get_tree().current_scene.get_node("global/AudioStreamPlayer").playing = true
