extends CharacterBody2D 
class_name EnemyController
var fighter : Fighter
@onready var move_state: State = $StateMachine/Move
@onready var light_attack_state: State = $StateMachine/LightAttack
@onready var heavy_attack_state: State = $StateMachine/HeavyAttack
@onready var hit_stun_state: State = $StateMachine/HitStun
@onready var block_state: State = $StateMachine/Block
@onready var got_hit_state: State = $StateMachine/Got_Hit

var distance_to_player: float 
var player: Fighter
var relative_pos_to_player: float
var hit_range: int=500
var move_direction: int=0
var distance_to_nearest_wall: float
var step :  int
var pos_wall_left: int =1152
var pos_wall_right: int = 0
var behaviour_mode: int  # 1 gleich attack; 0 = defense
var test = 1
func setup(assigned_fighter: Fighter)-> void:
	fighter = assigned_fighter
	fighter.set_direction(1)
	fighter.set_direction(0)
	fighter.set_block()
	fighter.release_block()
func _ready() -> void:
	player = get_tree().get_first_node_in_group("player")



# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	fighter.set_direction(0)
	check_distance_to_player()
	check_distance_to_wall()
	var player_state = get_player_state()
	if player_state == light_attack_state or player_state == heavy_attack_state: #  hier wird defensiv geblockt und nach hinter gelaufen um der attack auszuweichen
		behaviour_mode=-1
	elif player_state == block_state:  #block vom spieler wird mit heavy_attack bestraft(behavior_mode=ultraaggressiv)
		behaviour_mode = 2
	else:
		behaviour_mode=0 # neutral man läuft in attack range und schaut was man machen kann-> switched mit gewisser wahrscheinlichkait in den aggressiv mode und probiert den spieler mit ner light attack anzugreifen
	
	if behaviour_mode==-1:
		pass
	if behaviour_mode == 0:
		var prob: int =randi_range(0, 2)
		if prob<2:
			behaviour_mode= 1 # mit 50 % wahrscheinlichkeit wechselt der enemy in aggressive mode und greift mit light attacks an
		else:
			behaviour_mode= -1 #sonst wechselt die ai in den abwehr modus und blockt/läuft zurück

	var temp_player_state= get_player_state()
	if temp_player_state==null:
		return
	if temp_player_state.name == "Block":
		light_attack()
		
		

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
	fighter.deactivat_light_attack()
	
func block() ->void:
	fighter.set_block()
	
	
func check_distance_to_wall() :
	distance_to_nearest_wall =  min(abs(global_position.x-pos_wall_left), abs(global_position.x- pos_wall_right))


func check_distance_to_player():
	distance_to_player= fighter.global_position.distance_to(player.position)
	return distance_to_player
func move_in_range():
	get_move_direction()
	fighter.set_direction(move_direction)

func get_move_direction():
	relative_pos_to_player= 1/(global_position.x-player.global_position.x)
	move_direction = 0
	if relative_pos_to_player>0:
		move_direction=-1
		return move_direction
	if relative_pos_to_player<0:
		move_direction=1
		return move_direction
	else:
		move_direction=0
		return move_direction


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

func get_knockback(time) ->  void:
	get_move_direction()
	for i in range(0, time):
		fighter.set_direction(-(move_direction))
		await get_tree().create_timer(1/60).timeout
		fighter.set_direction(0)


func hold_distance(distance):

	if check_distance_to_player()>distance:
		fighter.set_direction(get_move_direction())
		
	if check_distance_to_player()< distance:
		fighter.set_direction(-(get_move_direction()))
