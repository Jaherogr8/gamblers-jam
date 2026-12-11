extends CharacterBody2D
class_name Fighter

@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var hitbox: Area2D = $Hitbox
@onready var state_machine: StateMachine = $StateMachine

@export var speed: float = 1000
@export var blocking_speed: float = 250
var got_hit: bool
var active_state : State
var direction: float = 0
var light_attack : bool = false
var heavy_attack : bool = false
var is_blocking : bool = false
var animated_sprite: AnimatedSprite2D
func setup(sprite: AnimatedSprite2D)-> void:
	animated_sprite = sprite
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


func _physics_process(_delta: float) -> void:
	move_and_slide()
func set_direction(move_direction: float)-> void:
	direction = move_direction
	var spriteframes: = get_child(5)


	if !spriteframes== animated_sprite:
		
		print("dein scheiß spriteframe ist kein spriteframe")
		return
	if move_direction==1:
		spriteframes.flip_h=false

	if move_direction==-1:
		spriteframes.flip_h=true


func set_heavy_attack()-> void:
	heavy_attack = true
func set_light_attack()-> void:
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


func _on_hurt_box_entered(area: Area2D) -> void:
	got_hit=true
	print("du wurdest gefingert")
	
func state_changed(state: State) -> void:
	active_state = state
	
	
