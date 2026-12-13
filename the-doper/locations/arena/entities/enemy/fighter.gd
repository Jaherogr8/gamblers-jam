extends CharacterBody2D
class_name Fighter
#@onready var hitbox_shape: CollisionPolygon2D = $Hitbox/hitbox_shape
@onready var animation_player: AnimationPlayer = $AnimationPlayer
var hitbox_light
@onready var state_machine: StateMachine = $StateMachine
@export var speed: float = 1000
@export var blocking_speed: float = 250
@export var hurt : State
var children : Array 
var got_hit: bool
var active_state : State
var direction: float = 0
var light_attack : bool = false
var heavy_attack : bool = false
var is_blocking : bool = false
var animated_sprite: AnimatedSprite2D
var sprite_frames
var hurtbox : Area2D
var damage_light: int = 5
var hitbox_heavy
var damage_heavy : int = 10




func setup(sprite: AnimatedSprite2D)-> void:
	animated_sprite = sprite
	sprite_frames =  get_child(5)
	
func setup_hitbox(light_hitbox, heavy_hitbox ):
	hitbox_light=light_hitbox
	hitbox_heavy=heavy_hitbox
func setup_hurtbox(new_hurtbox):
	hurtbox=new_hurtbox
	hurtbox.player_got_hit_light.connect(player_got_damage_light)
	hurtbox.enemy_got_hit_light.connect(enemy_got_damage_light)
	print("yallah")
	
	print("Player verbunden: ", hurtbox.player_got_hit_light.is_connected(player_got_damage_light))
	print("Enemy verbunden: ", hurtbox.enemy_got_hit_light.is_connected(enemy_got_damage_light))
	hurtbox.player_got_hit_heavy.connect(player_got_damage_heavy)
	hurtbox.enemy_got_hit_heavy.connect(enemy_got_damage_heavy)
	print("Player verbunden: ", hurtbox.player_got_hit_heavy.is_connected(player_got_damage_heavy))
	print("Enemy verbunden: ", hurtbox.enemy_got_hit_heavy.is_connected(enemy_got_damage_heavy))
func _ready() -> void:
	pass

func _physics_process(_delta: float) -> void:
	move_and_slide()

func set_direction(move_direction: float)-> void:
	direction = move_direction

func set_heavy_attack()-> void:
	heavy_attack = true

func set_light_attack()-> void:
	animation_player.play("light_attack")
	
	light_attack = true

func set_block()-> void:
	is_blocking = true

func release_block()-> void:
	is_blocking = false

func deactivat_light_attack()-> void:
	light_attack = false

func deactivate_heavy_attack()-> void:
	print("test")
	heavy_attack = false

func enable_hitbox_light():
	hitbox_light.enable()
	print("hitbox an")
	
func disable_hitbox_light():
	hitbox_light.disable()
	print("hitbox aus")




func enable_hitbox_heavy():
	hitbox_heavy.enable()
	print("hitbox an")
	
func disable_hitbox_heavy():
	hitbox_heavy.disable()
	print("hitbox aus")





	
func state_changed(state: State) -> void:
	active_state = state

func player_got_damage_light():
	print("player")
	if active_state == null:
		return

	if !active_state.name == "Block":
		GameManager.player_health -= damage_light
	else:
		print("er hat geblockt")
		
func enemy_got_damage_light():
	print("enemy")
	if active_state==null:
		print("schere")
		
		return

	if !active_state.name== "Block":
		GameManager.enemy_health -= damage_light
		state_machine.change_state(hurt)
	else:
		print("er hat geblockt")

func enemy_got_damage_heavy():
	print("enemy_2")
	if active_state==null:
		print("schere")
		
		return

	GameManager.enemy_health -= damage_heavy
	state_machine.change_state(hurt)

func player_got_damage_heavy():
	print("player")
	if active_state==null:
		print("schere")
		
		return

	GameManager.player_health -= damage_heavy
	state_machine.change_state(hurt)
