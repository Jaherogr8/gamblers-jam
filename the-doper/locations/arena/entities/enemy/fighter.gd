extends CharacterBody2D
class_name Fighter
#@onready var hitbox_shape: CollisionPolygon2D = $Hitbox/hitbox_shape
@onready var animation_player: AnimationPlayer = $AnimationPlayer
var hitbox
@onready var state_machine: StateMachine = $StateMachine
@export var speed: float = 1000
@export var blocking_speed: float = 250
var children : Array 
var got_hit: bool
var active_state : State
var direction: float = 0
var light_attack : bool = false
var heavy_attack : bool = false
var is_blocking : bool = false
var animated_sprite: AnimatedSprite2D
var sprite_frames

func setup(sprite: AnimatedSprite2D)-> void:
	animated_sprite = sprite
	sprite_frames =  get_child(5)
	
func setup_hitbox(new_hitbox ):
	hitbox=new_hitbox

# Called when the node enters the scene tree for the first time.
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

func enable_hitbox():
	hitbox.enable()
	print("hitbox an")
	
func disable_hitbox():
	hitbox.disable()
	print("hitbox aus")

	
func state_changed(state: State) -> void:
	active_state = state
