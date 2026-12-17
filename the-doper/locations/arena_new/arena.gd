extends Node2D
@onready var player_hp_bar: ProgressBar = $"CanvasLayer/player_hp-bar"
@onready var enemy_hp_bar: ProgressBar = $"CanvasLayer/enemy_hp-bar"
@onready var player: Boxer = $player
@onready var enemy: Boxer = $enemy
@onready var label: Label = $CanvasLayer/countdown/Label
@onready var timer: Timer = $CanvasLayer/countdown/Timer
var game_over: bool = false
var game_running: bool = false

func _ready() -> void:
	$"CanvasLayer/player_hp-bar".max_value = $player.health
	$"CanvasLayer/enemy_hp-bar".max_value = $enemy.health

func _process(_delta: float) -> void:
	if !game_running:
		label.text = str(int(timer.time_left) + 1)
	
	player_hp_bar.value = $player.health
	enemy_hp_bar.value = $enemy.health
	if enemy.health <= 0 and !game_over:
		game_over = true
		label.add_theme_color_override("font_color", Color.DARK_GREEN)
		label.text = "YOU WIN!!!"
		label.visible = true
	if player.health <= 0 and !game_over:
		game_over = true
		label.add_theme_color_override("font_color", Color.DARK_RED)
		label.text = "YOU LOOSE!!!"
		label.visible = true

func _on_timer_timeout() -> void:
	$player.process_mode = Node.PROCESS_MODE_INHERIT
	$enemy.process_mode = Node.PROCESS_MODE_INHERIT
	$CanvasLayer/countdown/Label.hide()
	get_tree().current_scene.fight_music()
	game_running = true
