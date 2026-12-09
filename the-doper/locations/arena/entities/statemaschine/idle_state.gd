extends State
@export var move_state: State
@export var block_state: State
func enter_state()-> void:
	fighter.animated_sprite.play("idle")
	fighter.velocity.x = 0
func physics_update(_delta: float)-> void:
	if fighter.direction != 0:
		switch_state.emit(move_state)
	if fighter.is_blocking == true:
		switch_state.emit(block_state) 
