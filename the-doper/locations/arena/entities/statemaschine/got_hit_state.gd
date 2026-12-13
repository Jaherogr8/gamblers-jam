extends State
@export var move_state: State
@export var idle_state: State

func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func enter_state()-> void:
	fighter.animated_sprite.play("hurt")
	fighter.animation_player.play("Hurt")
	


func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	if anim_name != "Hurt":
		return
	await get_tree().create_timer(GameManager.stun_time).timeout
	if fighter.direction != 0:
		switch_state.emit(move_state)
	else:
		switch_state.emit(idle_state)
