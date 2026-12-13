extends Node2D

class_name Hurtbox
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_hurt_box_area_entered(area: Area2D) -> void:
	var  type =  get_parent()
	print(type.name)
	if type.name == "Enemy":
		print("der enemy wurde gehittet")
	if type.name == "Player":
		print("der player wurde geschlagen")
