extends Node

#player_vars
var player_money : int = 5000
var player_strength : int = 0
var player_health : float = 100
var player_stamina: int = 0

var current_fight : int = 0
var max_fights : int = 0
# enemy_vars
var enemy_health: float = 100

var speed: int = 0
var strength: int = 0
var resistance: int = 0
var cooldown: int = 0
var block_percentage: int = 0
var strong_hit_percentage: int = 0


# general
var invincible = false
var stun_time : float = 0.1
