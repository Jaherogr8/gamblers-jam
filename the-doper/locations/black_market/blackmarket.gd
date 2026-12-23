extends Control
@export var inv: Inv
@onready var buttons: Array = $Shop_Layer/VBoxContainer.get_children().filter(func(node): return node is Button)

@export var items: Array[InvItem]

func _ready() -> void:
	for i in buttons.size():
		buttons[i].pressed.connect(_on_buttton_pressed.bind(i))
		buttons[i].mouse_entered.connect(hover)

func _on_buttton_pressed(index: int):
	if GameManager.tutorial_bought[index] and GameManager.tutorial:
		return
	else:
		GameManager.tutorial_bought[index] = true
	var item = items.get(index)
	if GameManager.player_money >= item.price:
		inv.insert(item)
		GameManager.player_money -= item.price
		$AudioStreamPlayer.play()
	else:
		$Label.visible = true
		await get_tree().create_timer(1).timeout
		$Label.visible = false

func hover():
	get_tree().current_scene.hover()
