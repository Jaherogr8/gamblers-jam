extends Node2D
@export var hurtbox : PackedScene
@export var fighter_scene: PackedScene
@export var enemy_scene: PackedScene
@export var player_animations: PackedScene
@export var enemy_animations: PackedScene
@export var camera: PackedScene
@export var hitbox : PackedScene
var player_spawn: Vector2 =Vector2(100, -64)
var enemy_spawn: Vector2 = Vector2(00,-64)

func _ready() -> void:
	#player wird instantiert
	
	#player_fighter
	var player_fighter = fighter_scene.instantiate() as Fighter
	player_fighter.name = "Player"
	player_fighter.global_position= player_spawn
	print(player_fighter)
	player_fighter.add_to_group("player")
	add_child(player_fighter)
	
	#player_controller
	var player_controller = PlayerController.new()
	player_controller.setup(player_fighter)
	add_child(player_controller)
	
	# player hurtbox
	var player_hurtbox = hurtbox.instantiate() 
	player_fighter.add_child(player_hurtbox)
	
	# player hitbox
	var player_hitbox = hitbox.instantiate() as Hitbox
	player_fighter.add_child(player_hitbox)
	player_fighter.setup_hitbox(player_hitbox)
	
	#player_animations
	var animated_sprite = player_animations.instantiate() as AnimatedSprite2D
	player_fighter.add_child(animated_sprite)
	var player_camera = camera.instantiate() as Camera2D
	player_fighter.add_child(player_camera)
	player_fighter.setup(animated_sprite)

	#enemy wird instantiert
	
	#enemy_fighter
	var enemy_fighter = fighter_scene.instantiate() as Fighter
	enemy_fighter.global_position= enemy_spawn
	print(enemy_fighter)
	add_child(enemy_fighter)	
	enemy_fighter.name= "Enemy"
	
	#enemy_controller
	var enemy_controller= EnemyController.new()
	add_child(enemy_controller)
	enemy_controller.setup(enemy_fighter)
	
	#enemy hurtbox
	var enemy_hurtbox = hurtbox.instantiate() as Hurtbox
	enemy_fighter.add_child(enemy_hurtbox)
	
	# enemy hitbox
	var enemy_hitbox = hitbox.instantiate() as Hitbox
	enemy_fighter.add_child(enemy_hitbox)
	enemy_fighter.setup_hitbox(enemy_hitbox)
	
	#enemy_animation
	var animated_sprite_2 = enemy_animations.instantiate() as AnimatedSprite2D
	enemy_fighter.add_child(animated_sprite_2)
	enemy_fighter.setup(animated_sprite_2)
