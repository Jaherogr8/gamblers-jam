extends State
@export var idle_state: State
@export var move_state: State
func enter_state()-> void:
	fighter.animated_sprite.play("block")
func physics_update(_delta: float)-> void:
	fighter.velocity.x = fighter.direction*fighter.blocking_speed
	if fighter.is_blocking == false:
		if fighter.direction != 0:
			switch_state.emit(move_state)
		else:
			switch_state.emit(idle_state)
