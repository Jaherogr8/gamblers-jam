extends CharacterBody2D 

class_name EnemyController

var fighter : Fighter

var distance_to_player: float 

var player: Fighter

var relative_pos_to_player

var hit_range=50

var move_direction=0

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
		move_direction =0
		if relative_pos_to_player>0:
			move_direction=-1
		print("rechts")
		if relative_pos_to_player<0:
			move_direction=1
			print("links")
		else:
			move_direction=0
			print("mitte")
		
		fighter.set_direction(move_direction)
		
func bait():
	var bait_factor=10
	fighter.set_direction(move_direction)
	await get_tree().create_timer(bait_factor).timeout
	fighter.set_direction(-move_direction)

func heavy_attack():
	fighter.set_heavy_attack()
	await get_tree().create_timer(0.8333).timeout
	fighter.deactivate_heavy_attack()
	
func light_attack():
	fighter.set_light_attack()
	await get_tree().create_timer(0.3333).timeout
	fighter.deactivate_light_attack()
	
