extends CharacterBody2D

class_name Boxer

const HEAVY_RANGE: int = 360
const LIGHT_RANGE: int = 285
var SPEED: int = 800
var rng = RandomNumberGenerator.new()
var timer_length: int = 1
var in_range: bool = false

@export var player: bool
@export var opponent: Boxer

var health: float = 100

var boxer: String
var speed: float = SPEED
var strength: float = 5
var direction: float
var animation: String
var animation_override: bool
var planned_hit: String = ""
var blocking: float = 1
var block_strength: float = 0.8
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
		block_strength = 0.4 - 0.1 * GameManager.block_percentage
	else:
		boxer = "enemy"
		#set difficulty
		block_strength = 0.5 - 0.4 * difficulty
		health = 200 + 50 * GameManager.current_fight
		timer_length = 1.1 - difficulty
		$Timer.start(timer_length)
		for response in responses.values():
			for i in response.size():
				response[i] = lerpf(easy_response[i], response[i], difficulty)	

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
		
		light_attack()
		heavy_attack()
		move()
	else:
		if $heavy_attack_area.overlaps_body(opponent):
			if !in_range:
				act(rng.rand_weighted(responses["close_response"]))
			in_range = true
		else:
			in_range = false
	move_and_slide()

func block():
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
		speed = 0
		$AnimatedSprite2D.play(boxer + "_heavy_attack")
		animation_override = true
		planned_hit = ""

func _on_animation_finished() -> void:
	animation_override = false
	speed = SPEED
	blocking = 1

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
	if $AnimatedSprite2D.animation == boxer + "_heavy_attack" and $AnimatedSprite2D.frame == 5 and $heavy_attack_area.overlaps_body(opponent):
		opponent.health -= strength * (1 + opponent.blocking)
	elif $AnimatedSprite2D.animation == boxer + "_light_attack" and $AnimatedSprite2D.frame == 1 and $light_attack_area.overlaps_body(opponent):
		opponent.health -= strength * opponent.blocking

func player_light_attack():
	if opponent.get_node("light_attack_area").overlaps_body(self):
		act(rng.rand_weighted(responses["light_attack_response"]))

func player_heavy_attack():
	if opponent.get_node("heavy_attack_area").overlaps_body(self):
		act(rng.rand_weighted(responses["block_response"]))

func player_block():
	if !animation_override:
		if $heavy_attack_area.overlaps_body(opponent):
			act(rng.rand_weighted(responses["block_response"]))
		else:
			block()

func act(action: Enums.Attacks):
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
		light_attack()
	elif action == Enums.Attacks.heavy_attack:
		planned_hit = "heavy_attack"
		heavy_attack()
	elif action == Enums.Attacks.block:
		block()
	elif action == Enums.Attacks.idle:
		direction = 0

func _on_timer_timeout() -> void:
	$Timer.start(timer_length + randf_range(-timer_length, timer_length))
	if !animation_override or $AnimatedSprite2D.animation == "enemy_block":
		if $heavy_attack_area.overlaps_body(opponent):
			act(rng.rand_weighted(responses["close_response"]))
		else:
			act(rng.rand_weighted(responses["distance_response"]))
