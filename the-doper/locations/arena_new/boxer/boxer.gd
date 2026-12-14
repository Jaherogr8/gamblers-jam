extends CharacterBody2D

class_name Boxer

var SPEED: int = 800

@export var player: bool
@export var opponent: Boxer

var speed: float = SPEED
var strength: float = 5
var direction: float
var animation: String
var animation_override: bool
var planned_hit: String = ""
var block_strength: float = 1

func _ready() -> void:
	if !player:
		while true:
			animation_override = false
			await get_tree().create_timer(randf_range(0.5, 4)).timeout
			var rand: int = randi_range(0,5)
			if rand == 0:
				direction = 1
			if rand == 1:
				direction = -1
			if rand == 2:
				block("enemy")
			if rand == 3:
				planned_hit = "light_attack"
			if rand == 4:
				planned_hit = "heavy_attack"
			if rand == 5:
				direction = 0
			light_attack("enemy")
			heavy_attack("enemy")
			move("enemy")

func _physics_process(_delta: float) -> void:
	if player:
		if Input.is_action_pressed("block"):
			block("player")
			
		elif Input.is_action_just_pressed("light_attack"):
			planned_hit = "light_attack"
		
		elif Input.is_action_just_pressed("heavy_attack"):
			planned_hit = "heavy_attack"
		
		direction = Input.get_axis("laufe_links", "laufe_rechts")
		
		light_attack("player")
		heavy_attack("player")
		move("player")
		
	move_and_slide()

func block(boxer: String):
	if !animation_override:
		speed = SPEED * 0.3
		$AnimatedSprite2D.play(boxer + "_block")
		animation_override = true
		block_strength = 0.5

func light_attack(boxer: String):
	if !animation_override and planned_hit == "light_attack":
		speed = SPEED * 0.7
		$AnimatedSprite2D.play(boxer + "_light_attack")
		animation_override = true
		planned_hit = ""

func heavy_attack(boxer: String):
	if !animation_override and planned_hit == "heavy_attack":
		speed = 0
		$AnimatedSprite2D.play(boxer + "_heavy_attack")
		animation_override = true
		planned_hit = ""

func _on_animation_finished() -> void:
	animation_override = false
	speed = SPEED
	block_strength = 1

func move(boxer: String):
	if direction:
		if !animation_override:
			if direction >= 0:
				$AnimatedSprite2D.play(boxer + "_walk")
			else:
				$AnimatedSprite2D.play_backwards(boxer + "_walk")
		velocity.x = direction * speed
	else:
		if !animation_override:
			$AnimatedSprite2D.play(boxer + "_idle")
		velocity.x = 0

func _on_frame_changed() -> void:
	if ($AnimatedSprite2D.animation == "player_heavy_attack" or $AnimatedSprite2D.animation == "enemy_heavy_attack") and $AnimatedSprite2D.frame == 5 and $heavy_attack_area.overlaps_body(opponent):
		var damage = strength * (1 + opponent.block_strength)
		if player:
			GameManager.enemy_health -= damage
		else:
			GameManager.player_health -= damage
	elif ($AnimatedSprite2D.animation == "player_light_attack" or $AnimatedSprite2D.animation == "enemy_light_attack") and $AnimatedSprite2D.frame == 1 and $light_attack_area.overlaps_body(opponent):
		var damage = strength * opponent.block_strength
		if player:
			GameManager.enemy_health -= damage
		else:
			GameManager.player_health -= damage
