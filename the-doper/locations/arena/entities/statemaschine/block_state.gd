extends State
@export var idle_state: State
func enter_state()-> void:
	fighter.animated_sprite.play("block")
func physics_update(_delta: float)-> void:
	fighter.velocity.x = fighter.direction*fighter.blocking_speed
	if fighter.is_blocking == false:
		switch_state.emit(idle_state)
