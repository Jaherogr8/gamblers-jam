extends RichTextLabel

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	var mouse_pos: Vector2 = get_global_mouse_position()
	position.x = mouse_pos.x + 20 if mouse_pos.x + 20 + size.x < get_viewport_rect().size.x else get_viewport_rect().size.x - size.x
	position.y = mouse_pos.y if mouse_pos.y + size.y < get_viewport_rect().size.y else get_viewport_rect().size.y - size.y
