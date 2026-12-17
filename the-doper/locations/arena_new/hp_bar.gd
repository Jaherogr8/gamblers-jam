extends ProgressBar
@export var enemy: bool

func _process(_delta: float) -> void:
	if enemy:
		value = GameManager.enemy_health
	else:
		value = GameManager.player_health
