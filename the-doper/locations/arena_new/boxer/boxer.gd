class_name Boxer extends CharacterBody2D

const HEAVY_RANGE: int = 360
const LIGHT_RANGE: int = 285
var SPEED: int = 800
var rng = RandomNumberGenerator.new()
var timer_length: float = 1
var in_range: bool = false
var reaction_time: float = 0.6

@onready var light_attack_sound: AudioStreamPlayer = $light_attack
@onready var heavy_attack_sound: AudioStreamPlayer = $heavy_attack

@export var player: bool
@export var opponent: Boxer

var health: float = 100

var boxer: String
var speed: float = SPEED
var strength: float = 2
var direction: float
var animation: String
var animation_override: bool
var planned_hit: String = ""
var blocking: float = 1
var block_strength: float = 0.8
var cooldown_speed_up: int = GameManager.cooldown
var difficulty = GameManager.current_fight/ GameManager.max_fights
var easy_response := [10, 10, 20, 20, 20, 20]
var responses := {
	"light_attack_response" : [0 , 30, 0 , 15, 5 , 50],
	"heavy_attack_response" : [0 , 40, 0 , 40, 15, 5 ],
	"block_response"        : [10, 0 , 0 , 5 , 70, 15],
	"distance_response"     : [60, 0 , 35, 0 , 0 , 5 ],
	"close_response"        : [0 , 20, 0 , 30, 30, 20],}

func _ready() -> void:
	if player:
		$AnimatedSprite2D.animation = "player_idle"
		boxer = "player"
		#use dopes
		health = 100 + 25 * GameManager.resistance
		strength += GameManager.strength
		block_strength = 0.4 - 0.1 * GameManager.block_percentage
		SPEED += 200 * GameManager.speed
		speed = SPEED
	else:
		$AnimatedSprite2D.animation = "enemy_idle"
		boxer = "enemy"
		#set difficulty
		block_strength = 0.5 - 0.4 * difficulty
		health = 100 + 20 * GameManager.current_fight
		strength += difficulty * 3
		$Timer.start(timer_length)
		for respons in responses.values():
			for i in respons.size():
				respons[i] = lerpf(easy_response[i], respons[i], difficulty)	

func _physics_process(_delta: float) -> void:
	if player:
		if Input.is_action_just_pressed("block"):
			opponent.player_block()
		
		if Input.is_action_pressed("block"):
			block()
		
		elif Input.is_action_just_pressed("light_attack"):
			planned_hit = "light_attack"
		
		elif Input.is_action_just_pressed("heavy_attack"):
			planned_hit = "heavy_attack"
		
		direction = Input.get_axis("laufe_links", "laufe_rechts")
		
		move()
	else:
		if $heavy_attack_area.overlaps_body(opponent):
			if !in_range:
				act(rng.rand_weighted(responses["close_response"]))
			in_range = true
		else:
			in_range = false
	light_attack()
	heavy_attack()
	move_and_slide()

func block():
	if $AnimatedSprite2D.animation == boxer + "_hurt":
		return
	speed = SPEED * 0.3
	$AnimatedSprite2D.play(boxer + "_block")
	animation_override = true
	blocking = block_strength

func light_attack():
	if !animation_override and planned_hit == "light_attack":
		if player:
			opponent.player_light_attack()
		speed = SPEED * 0.7
		$AnimatedSprite2D.play(boxer + "_light_attack")
		animation_override = true
		planned_hit = ""

func heavy_attack():
	if !animation_override and planned_hit == "heavy_attack":
		if player:
			opponent.player_heavy_attack()
		speed *= 0.2
		$AnimatedSprite2D.play(boxer + "_heavy_attack")
		animation_override = true
		planned_hit = ""

func _on_animation_finished() -> void:
	speed = SPEED
	blocking = 1
	animation_override = false
	if !player:
		response()

func move():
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
	#heavy_attack
	if $AnimatedSprite2D.animation == boxer + "_heavy_attack" and $AnimatedSprite2D.frame == 5 and $heavy_attack_area.overlaps_body(opponent):
		opponent.health -= strength * (1 + opponent.blocking) * 1.5
		heavy_attack_sound.play()
		if opponent.get_node("AnimatedSprite2D").animation == opponent.boxer + "_block":
			opponent.get_node("AnimatedSprite2D").play(opponent.boxer + "_stun", 1 + int(opponent.player) * cooldown_speed_up)
			opponent.planned_hit = ""
		else:
			opponent.get_node("AnimatedSprite2D").play(opponent.boxer + "_hurt", 1 + int(opponent.player) * cooldown_speed_up)
		opponent.animation_override = true
	#light_attack
	elif $AnimatedSprite2D.animation == boxer + "_light_attack" and $AnimatedSprite2D.frame == 1 and $light_attack_area.overlaps_body(opponent):
		opponent.health -= strength * opponent.blocking
		light_attack_sound.play()
		if opponent.get_node("AnimatedSprite2D").animation == opponent.boxer + "_heavy_attack":
			opponent.get_node("AnimatedSprite2D").play(opponent.boxer + "_stun", 1 + int(opponent.player) * cooldown_speed_up)
			opponent.planned_hit = ""
		else:
			if opponent.get_node("AnimatedSprite2D").animation == opponent.boxer + "_block":
				$AnimatedSprite2D.play(boxer + "_stun", 1 + int(player) * cooldown_speed_up)
			else:
				opponent.get_node("AnimatedSprite2D").play(opponent.boxer + "_hurt", 1 + int(opponent.player) * cooldown_speed_up)
		opponent.animation_override = true

func player_light_attack():
	if opponent.get_node("light_attack_area").overlaps_body(self):
		act(rng.rand_weighted(responses["light_attack_response"]))

func player_heavy_attack():
	if opponent.get_node("heavy_attack_area").overlaps_body(self):
		act(rng.rand_weighted(responses["heavy_attack_response"]))

func player_block():
	if !animation_override:
		if $heavy_attack_area.overlaps_body(opponent):
			act(rng.rand_weighted(responses["block_response"]))

func act(action: Enums.Attacks):
	await get_tree().create_timer((reaction_time - difficulty/2) * randf_range(0.5, 1.5)).timeout
	if !animation_override or $AnimatedSprite2D.animation == "enemy_block":
		_on_animation_finished()
	if action == Enums.Attacks.run_forward:
		direction = -1
		move()
	elif action == Enums.Attacks.run_back:
		direction = 1
		move()
	else:
		direction = 0
		move()
	if action == Enums.Attacks.light_attack:
		planned_hit = "light_attack"
	elif action == Enums.Attacks.heavy_attack:
		planned_hit = "heavy_attack"
	elif action == Enums.Attacks.block:
		block()
	elif action == Enums.Attacks.idle:
		direction = 0

func _on_timer_timeout() -> void:
	$Timer.start(timer_length + randf_range(-timer_length, timer_length))
	response()

func response() -> void:
	if !animation_override or $AnimatedSprite2D.animation == "enemy_block":
		if $heavy_attack_area.overlaps_body(opponent):
			act(rng.rand_weighted(responses["close_response"]))
		else:
			act(rng.rand_weighted(responses["distance_response"]))
