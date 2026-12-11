extends State
@export var move_state: State
@export var block_state: State
@export var light_attack_state: State
@export var heavy_attack_state: State
@export var got_hit: State
func enter_state()-> void:
	fighter.animated_sprite.play("idle")
	fighter.velocity.x = 0
func physics_update(_delta: float)-> void:
	if fighter.heavy_attack == true:
		switch_state.emit(heavy_attack_state)
	if fighter.light_attack == true:
		switch_state.emit(light_attack_state) 
	if fighter.direction != 0:
		switch_state.emit(move_state)
	if fighter.is_blocking == true:
		switch_state.emit(block_state) 
	if fighter.got_hit:
		switch_state.emit(got_hit)
	
