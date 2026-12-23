extends Control
@onready var enemy_hp_bar: ProgressBar = $"enemy_hp-bar"
var money: int
var money_mult: int = 100
var count_up: bool = false
var money_gain = 0
@onready var money_gain_label: Label = $money_gain
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if count_up:
		money_gain += float(money) / 2 * delta
		money_gain_label.text = "+$" + str(int(money_gain))
		if money_gain >= money:
			count_up = false
			money_gain_label.text = "+$" + str(money)

func end(enemy_max_hp: float, enemy_hp: float, win: bool):
	enemy_hp_bar.max_value = enemy_max_hp
	enemy_hp_bar.value = enemy_max_hp
	var tween : Tween = create_tween()
	tween.tween_property(enemy_hp_bar, "value", max(enemy_hp, 0.0), 1.5).set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_CUBIC)
	if win:
		$Headder.text = "YOU WIN!"
		$"Sub Text".text = "Congratulations! You made it.\nHope you didn't use any doping,\nthat would be highly illegal..." 
	else: 
		$Headder.text = "YOU LOOSE!"
		$"Sub Text".text = "You're just too bad for this game.\nYou'll have to  \"train\" a bit more for next time."
	money = int((1 - enemy_hp / enemy_max_hp) * GameManager.current_fight * money_mult + int(win) * GameManager.current_fight * money_mult)
	print(money)
	count_up = true
	GameManager.player_money += money
	if win and GameManager.current_fight < GameManager.max_fights:
		GameManager.current_fight += 1


func _on_button_pressed() -> void:
	get_tree().current_scene.change_scene("res://locations/home/home_screen.tscn")


func _on_button_mouse_entered() -> void:
	get_tree().current_scene.hover()
