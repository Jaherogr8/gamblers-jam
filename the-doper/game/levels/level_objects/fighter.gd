extends CharacterBody2D
class_name Fighter
@export var speed: float = 1000
var direction: float = 0
var light_attack : bool = false
var heavy_attack : bool = false
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


func _physics_process(_delta: float) -> void:
	velocity.x = direction*speed
	move_and_slide()
func set_direction(move_direction: float)-> void:
	direction = move_direction
func set_heavy_attack()-> void:
	print("haevy atttack")
func set_light_attack()-> void:
	print("light attack")
func set_block()-> void:
	print("block")
