extends CharacterBody2D
class_name Fighter
@onready var hitbox_shape: CollisionPolygon2D = $Hitbox/hitbox_shape
@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var hitbox: Area2D = $Hitbox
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

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	hitbox.monitoring = false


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


func get_type() -> String:
	children = get_children()
	for element in children:
		if element.name == "EnemyFighter":
			return "enemy"
		if element.name == "PlayerFighter":
			return "player"
		else: 
			return "none"
func _on_hurt_box_entered(area: Area2D) -> void:
	got_hit=true
	print("du wurdest gefingert")
	got_hit= false
	
	
func state_changed(state: State) -> void:
	active_state = state
