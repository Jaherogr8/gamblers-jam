extends Node2D
@onready var player_hp_bar: ProgressBar = $"CanvasLayer/player_hp-bar"
@onready var enemy_hp_bar: ProgressBar = $"CanvasLayer/enemy_hp-bar"
@onready var player: Boxer = $player
@onready var enemy: Boxer = $enemy
@onready var label: Label = $CanvasLayer/countdown/Label
@onready var timer: Timer = $CanvasLayer/countdown/Timer

var game_over: bool = false
var game_running: bool = false
@onready var enemy_max_hp: float = enemy.health

func _ready() -> void:
	player_hp_bar.max_value = player.health
	enemy_hp_bar.max_value = enemy.health

func _process(_delta: float) -> void:
	if !game_running:
		label.text = str(int(timer.time_left) + 1)
	
	if enemy.health <= 0 and !game_over:
		gameover(true)
		#label.add_theme_color_override("font_color", Color.DARK_GREEN)
		#label.text = "YOU WIN!!!"
		#label.visible = true
		#$CanvasLayer/countdown/Button.visible = true
	if player.health <= 0 and !game_over:
		gameover(false)
		#label.add_theme_color_override("font_color", Color.DARK_RED)
		#label.text = "YOU LOOSE!!!"
		#label.visible = true
		#$CanvasLayer/countdown/Button.visible = true


func _physics_process(delta: float) -> void:
	player_hp_bar.value = lerp(player_hp_bar.value, player.health, 1.0 - exp(-8 * delta))
	enemy_hp_bar.value = lerp(enemy_hp_bar.value, enemy.health, 1.0 - exp(-8 * delta))
	
func _on_timer_timeout() -> void:
	$player.process_mode = Node.PROCESS_MODE_INHERIT
	$enemy.process_mode = Node.PROCESS_MODE_INHERIT
	$CanvasLayer/countdown/Label.hide()
	game_running = true


func _on_countdown_finished() -> void:
	$CanvasLayer/fight_music_main.play()

func gameover(win: bool):
	game_over = true
	$CanvasLayer/fight_music_main.stop()
	if win:
		$CanvasLayer/fight_music_end_cheering.play()
	else:
		$CanvasLayer/fight_music_end_booing.play()
	$player.process_mode = Node.PROCESS_MODE_DISABLED
	$enemy.process_mode = Node.PROCESS_MODE_DISABLED
	$CanvasLayer/end_screen.visible = true
	$CanvasLayer/end_screen.end(enemy_max_hp, enemy.health, win)
