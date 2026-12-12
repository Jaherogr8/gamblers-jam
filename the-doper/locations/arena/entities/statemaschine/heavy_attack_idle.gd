extends State
@export var move_state: State
@export var idle_state: State
func enter_state()-> void:
	fighter.animated_sprite.play("heavy_attack")
	fighter.animation_player.play("heavy_attack")

func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	#print("Animation finished: "+ anim_name)
	if anim_name != "heavy_attack":
		return

	if fighter.direction != 0:
		#print("1")
		switch_state.emit(move_state)
	else:
		#print("2")
		switch_state.emit(idle_state)
