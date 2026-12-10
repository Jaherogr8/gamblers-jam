extends Node2D
@export var fighter_scene: PackedScene
@export var player_animations: PackedScene
func _ready() -> void:
	var player_fighter = fighter_scene.instantiate() as Fighter
	player_fighter.add_to_group("player_fighter")
	add_child(player_fighter)
	
	var player_controller = PlayerController.new()
	add_child(player_controller)
	player_controller.setup(player_fighter)
	var animated_sprite = player_animations.instantiate() as AnimatedSprite2D
	player_fighter.add_child(animated_sprite)
	player_fighter.setup(animated_sprite)
