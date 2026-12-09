extends CharacterBody2D
var fighter: Fighter
var distance_to_player: float 
var player


func _ready() -> void:
	player= get_tree().get_first_node_in_group("player")


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	distance_to_player= global_position.distance_to(player.position)
	print("")
