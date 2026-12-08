extends State
func enter_state()-> void:
	fighter.animated_sprite.play("walk")
func physics_update(_delta: float)-> void:
	fighter.velocity.x = fighter.direction*fighter.speed
