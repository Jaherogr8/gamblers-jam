extends Node
class_name PlayerController
var fighter : Fighter

func setup(assigned_fighter: Fighter)-> void:
	fighter = assigned_fighter

func _physics_process(delta: float) -> void:
	if not fighter:
		return
	var move_direction : float = Input.get_axis("laufe_links", "laufe_rechts")
	if Input.is_action_just_pressed("heavy_attack"):
		heavy_attack()
	if Input.is_action_just_pressed("light_attack"):
		light_attack()
	if Input.is_action_pressed("block"):
		block()
	if Input.is_action_just_released("block"):
		released_block()
	fighter.set_direction(move_direction)
func heavy_attack()-> void:
	fighter.set_heavy_attack()
func light_attack()-> void:
	fighter.set_light_attack()
func block()-> void:
	fighter.set_block()
func released_block()-> void:
	fighter.release_block()
