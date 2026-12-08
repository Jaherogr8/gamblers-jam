extends State
func physics_update(_delta: float)-> void:
	fighter.velocity.x = fighter.direction*fighter.speed
