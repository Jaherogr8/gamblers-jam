extends Button
signal menu_entered(location: String)

func _on_pressed() -> void:
	menu_entered.emit("res://locations/black_market/blackmarket.tscn")
