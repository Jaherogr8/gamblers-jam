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
	var fighter_children: Array= fighter.get_children()
	var fighter_animation: Array 
	for element in fighter_children:
		if element is AnimatedSprite2D :
			fighter_animation.append(element)
			
			
	if !fighter_animation.size()==0:
		if fighter.direction== 1:
			#fighter_animation[0].flip_h= false
			if !fighter.hitbox_light == null:
				fighter.hitbox_light.scale.x= 1
				fighter.hitbox_heavy.scale.x = 1
			else:
				print("mannn was denn jetzt los")
		if fighter.direction == -1:
			fighter_animation[0].flip_h =true
			if !fighter.hitbox_light == null:
				fighter.hitbox_light.scale.x = -1
				fighter.hitbox_heavy.scale.x = -1

			else:
				print("mannn was denn jetzt los")


	



func exit_state()-> void:
	fighter.velocity = Vector2.ZERO
