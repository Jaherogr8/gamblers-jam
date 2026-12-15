extends Node2D

func _ready() -> void:
	$"CanvasLayer/player_hp-bar".max_value = $player.health
	$"CanvasLayer/enemy_hp-bar".max_value = $enemy.health

func _process(delta: float) -> void:
	$"CanvasLayer/player_hp-bar".value = $player.health
	$"CanvasLayer/enemy_hp-bar".value = $enemy.health
