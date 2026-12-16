extends Timer

func _process(delta: float) -> void:
	$Label.text = str(int(time_left) + 1)
