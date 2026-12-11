extends Control
@export var item: InvItem

func _ready() -> void:
	$Sprite2D.texture = item.texture
	$price.text = str(item.price) + "$"
	$name.text = item.name
