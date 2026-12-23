extends Button
signal menu_entered(location: String)
func _on_pressed() -> void:
	if GameManager.tutorial and !GameManager.tutorial_ready:
		return
	menu_entered.emit("res://locations/arena_new/arena.tscn")
	GameManager.tutorial = false
