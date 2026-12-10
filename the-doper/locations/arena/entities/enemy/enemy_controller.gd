extends CharacterBody2D 
class_name EnemyController
var fighter : Fighter
var distance_to_player: float 
var player: Fighter

var relative_pos_to_player
var hit_range=50

func setup(assigned_fighter: Fighter)-> void:
	fighter = assigned_fighter

func _ready() -> void:
	player= get_tree().get_first_node_in_group("player")


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	relative_pos_to_player= 1/(global_position.x-player.global_position.x)
	print(relative_pos_to_player)
	distance_to_player= global_position.distance_to(player.position)
	print(distance_to_player)

	if distance_to_player> hit_range:
		var move_direction: int
		if relative_pos_to_player>0:
			move_direction=1
		if relative_pos_to_player<-1:
			move_direction=-1
		else:
			move_direction=0
		
		fighter.set_direction(move_direction)
		
