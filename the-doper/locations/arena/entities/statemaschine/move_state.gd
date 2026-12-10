extends State
@export var idle_state: State
@export var block_state: State
@export var light_attack_state: State
@export var heavy_attack_state: State
func enter_state()-> void:

	fighter.animated_sprite.play("walk")
	
func physics_update(_delta: float)-> void:
	fighter.velocity.x = fighter.direction*fighter.speed
	if fighter.heavy_attack == true:
		switch_state.emit(heavy_attack_state)
	if fighter.light_attack == true:
		switch_state.emit(light_attack_state)
	if fighter.direction == 0:
		switch_state.emit(idle_state)
	if fighter.is_blocking == true:
		switch_state.emit(block_state)
func exit_state()-> void:
	fighter.velocity = Vector2.ZERO
