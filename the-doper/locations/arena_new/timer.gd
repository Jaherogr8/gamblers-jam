extends Label
@onready var timer := $Timer

func _process(_delta: float) -> void:
	text = str(int(timer.time_left) + 1)
