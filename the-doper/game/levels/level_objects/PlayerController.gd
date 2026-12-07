extends Node
class_name PlayerController

var fighter : Fighter
func setup(assigned_fighter: Fighter)-> void:
	fighter = assigned_fighter
func _physics_process(delta: float) -> void:
	if not fighter:
		return
	var input_direction : float = Input.get_axis("laufe_links", "laufe_rechts")
	print(input_direction)
	fighter.set_direction(input_direction)
