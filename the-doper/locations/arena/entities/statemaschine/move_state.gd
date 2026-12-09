extends State
@export var idle_state: State
func enter_state()-> void:
	fighter.animated_sprite.play("walk")
func physics_update(_delta: float)-> void:
	fighter.velocity.x = fighter.direction*fighter.speed
	if fighter.direction == 0:
		switch_state.emit(idle_state)
func exit_state()-> void:
	fighter.velocity = Vector2.ZERO
