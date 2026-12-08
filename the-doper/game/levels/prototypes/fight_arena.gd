extends Node2D
@export var fighter_scene: PackedScene
func _ready() -> void:
	var player_fighter = fighter_scene.instantiate() as Fighter
	add_child(player_fighter)
	
	var player_controller = PlayerController.new()
	add_child(player_controller)
	player_controller.setup(player_fighter)
	
