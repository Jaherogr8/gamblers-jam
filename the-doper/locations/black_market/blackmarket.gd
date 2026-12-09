extends Control

var buy_value : int =20

@export var item1: InvItem
@export var inv: Inv
@export var item2: InvItem
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_button_pressed() -> void:
	
	if GameManager.player_money>=item1.price:
		GameManager.player_money -= item1.price
		inv.insert(item1)


	else:
		print("nicht genügend dinare"+"  scheiß kapitalismus")


func _on_buy_2_pressed() -> void:
		if GameManager.player_money>=item2.price:
			GameManager.player_money -= item2.price
			inv.insert(item2)


		else:
			print("nicht genügend dinare"+"  scheiß kapitalismus")
