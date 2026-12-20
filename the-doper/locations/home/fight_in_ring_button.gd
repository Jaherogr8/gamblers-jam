extends Button
signal menu_entered(location: String)
func _on_pressed() -> void:
	if GameManager.tutorial_ready or !GameManager.tutorial:
		menu_entered.emit("res://locations/arena_new/arena.tscn")
		GameManager.tutorial = false
