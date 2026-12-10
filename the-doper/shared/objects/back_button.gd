extends Button

func _on_pressed() -> void:
	get_tree().current_scene.change_scene("res://locations/home/home_screen.tscn")
