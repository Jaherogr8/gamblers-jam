extends CharacterBody2D

class_name Boxer

const HEAVY_RANGE: int = 360
const LIGHT_RANGE: int = 285
var SPEED: int = 800
var rng = RandomNumberGenerator.new()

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
var block_strength: float = 1
var difficulty = GameManager.current_fight/ GameManager.max_fights
var easy_response := [10, 10, 20, 20, 20, 20]
var responses := {
	"light_attack_response" : [0 , 30, 0 , 15, 5 , 50],
	"heavy_attack_response" : [0 , 40, 0 , 40, 15, 5 ],
	"block_response"        : [20, 0 , 0 , 10, 45, 25],
	"distance_response"     : [60, 0 , 35, 0 , 0 , 5 ],
	"close_response"        : [0 , 20, 0 , 30, 30, 20],
}

func _ready() -> void:
	if player:
		boxer = "player"
		health = 100 + 25 * GameManager.resistance
	else:
		boxer = "enemy"
		for response in responses.values():
			for i in response.size():
				response[i] = lerpf(easy_response[i], response[i], difficulty)	

func _physics_process(_delta: float) -> void:
	if player:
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
		
	move_and_slide()

func block():
	if !animation_override:
		speed = SPEED * 0.3
		$AnimatedSprite2D.play(boxer + "_block")
		if player:
			animation_override = true
		block_strength = 0.5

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
		speed = 0
		$AnimatedSprite2D.play(boxer + "_heavy_attack")
		animation_override = true
		planned_hit = ""

func _on_animation_finished() -> void:
	animation_override = false
	speed = SPEED
	block_strength = 1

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
		opponent.health -= strength * (1 + opponent.block_strength)
	elif $AnimatedSprite2D.animation == boxer + "_light_attack" and $AnimatedSprite2D.frame == 1 and $light_attack_area.overlaps_body(opponent):
		var damage = strength * opponent.block_strength
		opponent.health -= strength * opponent.block_strength

func player_light_attack():
	if opponent.get_node("light_attack_area").overlaps_body(self):
		act(rng.rand_weighted(responses["light_attack_response"]))

func act(action: Enums.Attacks):
	print(action)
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
