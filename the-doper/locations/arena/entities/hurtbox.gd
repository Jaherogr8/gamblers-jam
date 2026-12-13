extends Area2D

class_name Hurtbox
var damage: float = 20
signal enemy_got_hit_light
signal player_got_hit_light
signal player_got_hit_heavy
signal enemy_got_hit_heavy
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass




func _on_hurtbox_entered(area: Area2D) -> void:

	if area.name == "Hitbox_light":

		var  type =  get_parent()

		if type.name == "Enemy":
			enemy_got_hit_light.emit()

		if type.name == "Player":
			player_got_hit_light.emit()

	if area.name == "Hitbox_heavy":
		var  type =  get_parent()
		print("was los")
		if type.name == "Enemy":
			print("hier")
			enemy_got_hit_heavy.emit()

		if type.name == "Player":
			print("dort")
			player_got_hit_heavy.emit()
