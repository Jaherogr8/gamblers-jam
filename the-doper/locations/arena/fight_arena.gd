extends Node2D
@export var hurtbox : PackedScene
@export var fighter_scene: PackedScene
@export var enemy_scene: PackedScene
@export var player_animations: PackedScene
@export var enemy_animations: PackedScene
@export var camera: PackedScene
@export var hitbox : PackedScene
@export var hitbox_heavy : PackedScene

var player_spawn: Vector2 =Vector2(100, -64)
var enemy_spawn: Vector2 = Vector2(00,-64)
var player_fighter
var enemy_fighter
func _ready() -> void:
	#player wird instantiert
	
	#player_fighter
	player_fighter = fighter_scene.instantiate() as Fighter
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
	var player_hitbox_light = hitbox.instantiate() as Hitbox_light
	player_fighter.add_child(player_hitbox_light)
	var player_hitbox_heavy = hitbox_heavy.instantiate() as Hitbox_heavy
	player_fighter.add_child(player_hitbox_heavy)
	player_fighter.setup_hitbox(player_hitbox_light, player_hitbox_heavy)
	player_fighter.setup_hurtbox(player_hurtbox)
	
	player_hurtbox.collision_layer = 1
	player_hurtbox.collision_mask = 8

	player_hitbox_light.collision_layer = 4
	player_hitbox_light.collision_mask = 2
	player_hitbox_heavy.collision_layer = 4
	player_hitbox_heavy.collision_mask = 2
	
	#player_animations
	var animated_sprite = player_animations.instantiate() as AnimatedSprite2D
	player_fighter.add_child(animated_sprite)
	var player_camera = camera.instantiate() as Camera2D
	player_fighter.add_child(player_camera)
	player_fighter.setup(animated_sprite)

	#enemy wird instantiert
	
	#enemy_fighter
	enemy_fighter = fighter_scene.instantiate() as Fighter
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
	enemy_hurtbox.collision_layer = 1
	enemy_fighter.setup_hurtbox(enemy_hurtbox)
	# enemy hitbox
	var enemy_hitbox_light = hitbox.instantiate() as Hitbox_light
	enemy_fighter.add_child(enemy_hitbox_light)
	var enemy_hitbox_heavy = hitbox_heavy.instantiate() as Hitbox_heavy
	enemy_fighter.add_child(enemy_hitbox_heavy)
	enemy_fighter.setup_hitbox(enemy_hitbox_light, enemy_hitbox_heavy)
	
	
	enemy_hurtbox.collision_layer = 2
	enemy_hurtbox.collision_mask = 4

	enemy_hitbox_light.collision_layer = 8
	enemy_hitbox_light.collision_mask = 1
	enemy_hitbox_heavy.collision_layer = 8
	enemy_hitbox_heavy.collision_mask = 1
	#enemy_animation
	var animated_sprite_2 = enemy_animations.instantiate() as AnimatedSprite2D
	enemy_fighter.add_child(animated_sprite_2)
	enemy_fighter.setup(animated_sprite_2)


func _physics_process(delta: float) -> void:
	#print(GameManager.player_health, " player health")
	#print(GameManager.enemy_health, " enemy health")
	if GameManager.enemy_health<= 0:
		print("Der enemy ist jetzt tot")
		remove_child(enemy_fighter)
		GameManager.player_health = 100
		GameManager.enemy_health = 100
		get_tree().current_scene.change_scene("res://locations/home/home_screen.tscn")
	if GameManager.player_health<= 0:
		print("Du bist jetzt tot")
		remove_child(player_fighter)
		GameManager.player_health = 100
		GameManager.enemy_health = 100
		get_tree().current_scene.change_scene("res://locations/home/home_screen.tscn")
