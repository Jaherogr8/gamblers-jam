extends CharacterBody2D 
class_name EnemyController
var fighter : Fighter

var distance_to_player: float 
var player: Fighter
var relative_pos_to_player: float
var hit_range: int=500
var move_direction: int=0
var distance_to_nearest_wall: float
var step :  int
var pos_wall_left: int =1152
var pos_wall_right: int = 0


func setup(assigned_fighter: Fighter)-> void:
	fighter = assigned_fighter

func _ready() -> void:
	player = get_tree().get_first_node_in_group("player")


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	fighter.set_direction(0)
	check_distance_to_player()
	check_distance_to_wall()
	if distance_to_player> hit_range:
		move_in_range()

func bait() -> void:
	get_move_direction()
	var bait_factor=10
	fighter.set_direction(move_direction)
	await get_tree().create_timer(bait_factor).timeout
	fighter.set_direction(-move_direction)

func heavy_attack()->void:
	fighter.set_heavy_attack()
	await get_tree().create_timer(0.8333).timeout
	fighter.deactivate_heavy_attack()
	
func light_attack() -> void:
	fighter.set_light_attack()
	await get_tree().create_timer(0.3333).timeout
	fighter.deactivate_light_attack()
	
func check_distance_to_wall() :
	distance_to_nearest_wall =  min(abs(global_position.x-pos_wall_left), abs(global_position.x- pos_wall_right))


func check_distance_to_player():
	distance_to_player= fighter.global_position.distance_to(player.position)
	
func move_in_range():
	get_move_direction()
	fighter.set_direction(move_direction)

func get_move_direction():
	relative_pos_to_player= 1/(global_position.x-player.global_position.x)
	move_direction = 0
	if relative_pos_to_player>0:
		move_direction=-1
	if relative_pos_to_player<0:
		move_direction=1
	else:
		move_direction=0


func dodge() -> void:
	pass 
	

func move_backwards(step):
	get_move_direction()
	fighter.set_direction(-move_direction)
	await get_tree().create_timer(step).timeout
	fighter.set_direction(0)
	
func move_forwards(step):
	get_move_direction()
	fighter.set_direction(move_direction)
	await get_tree().create_timer(step).timeout
	fighter.set_direction(0)

func get_player_state() -> State:
	var state: State = player.active_state
	return state
