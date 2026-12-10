extends Node2D
@export var fighter_scene: PackedScene
@export var enemy_scene: PackedScene
@export var player_animations: PackedScene
@export var enemy_animation: PackedScene
var player_spawn: Vector2 =Vector2(100, 20)
var enemy_spawn: Vector2 = Vector2(00,20)
func _ready() -> void:
	var player_fighter = fighter_scene.instantiate() as Fighter
	player_fighter.global_position= player_spawn
	print(player_fighter)
	
	var enemy_fighter = fighter_scene.instantiate() as Fighter
	add_child(enemy_fighter)

	
	
	player_fighter.add_to_group("player")
	add_child(player_fighter)
	
	
	var player_controller = PlayerController.new()
	enemy_fighter.global_position= enemy_spawn
	
	
	add_child(player_controller)
	print(enemy_fighter.global_position)
	print(enemy_spawn)
	player_controller.setup(player_fighter)
	
	var animated_sprite = player_animations.instantiate() as AnimatedSprite2D
	player_fighter.add_child(animated_sprite)
	player_fighter.setup(animated_sprite)


	var enemy_controller= EnemyController.new()
	add_child(enemy_controller)
	enemy_fighter.global_position= enemy_spawn
	enemy_controller.setup(enemy_fighter)

	var enemy_animation = enemy_animation.instantiate() as AnimatedSprite2D
	enemy_fighter.add_child(animated_sprite)
	enemy_fighter.setup(animated_sprite)

	
