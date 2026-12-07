extends Control

var buy_value : int =20


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_button_pressed() -> void:
	
	if GameManager.player_money>buy_value:
		GameManager.player_money -= buy_value
	else:
		print("nicht genügend dinare"+"  scheis kapitalismus")
