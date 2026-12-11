extends Node2D
@onready var money_counter: Label = $Root/Money_counter


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:

	money_counter.text = str(GameManager.player_money) + "$"

		

# greift auf die globale variable player_money zu und verändert sie um den Preis des Items
