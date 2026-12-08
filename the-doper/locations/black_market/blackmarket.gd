extends Control

var buy_value : int =20

@export var item: InvItem
@export var inv: Inv
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_button_pressed() -> void:
	
	if GameManager.player_money>item.price:
		GameManager.player_money -= item.price
		inv.insert(item)

	else:
		print("nicht genügend dinare"+"  scheis kapitalismus")
