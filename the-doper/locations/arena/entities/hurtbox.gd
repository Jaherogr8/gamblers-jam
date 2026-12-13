extends Area2D

class_name Hurtbox
var damage: float = 20
signal enemy_got_hit_light
signal player_got_hit_light
 

func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass




func _on_hurtbox_entered(area: Area2D) -> void:
	print("hallo")
	if area.name == "hitbox":
		print("hi")
		var  type =  get_parent()
		print(type.name)
		if type.name == "Enemy":
			enemy_got_hit_light.emit()
			print("supa")
		if type.name == "Player":
			player_got_hit_light.emit()
			print("supa")
		print("es ist iwas rein gegangen")
	if area.name == "hitbox_heavy":
		pass
