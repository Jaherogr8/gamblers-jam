extends Node

#player_vars
var player_money : int = 100
var player_strength : int = 0
var player_stamina: int = 0

var current_fight : float = 1
var max_fights : float = 10

# enemy_vars
var speed: int = 0
var strength: int = 0
var resistance: int = 0
var cooldown: int = 0
var block_percentage: int = 0
var strong_hit_percentage: int = 0


# general
var invincible = false
var stun_time : float = 0.1

var tutorial: bool = false
var tutorial_ready: bool = false
var tutorial_bought: Array[bool] = [false, true, true, true, true, true, true, true, false, false]
var tutorial_brewed: bool = false
var tutorial_step: int = 0

var mobile_support: bool = false
