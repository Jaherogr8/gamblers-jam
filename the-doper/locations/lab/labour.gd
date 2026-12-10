extends Control
var item_in_hand: InvSlot
@export var inventory: Inv

func _on_inventory_ui_clicked_on_ingredient(inv_slot: InvSlot) -> void:
	if item_in_hand:
		item_in_hand.amount += 1
	item_in_hand = inv_slot
	inventory.remove(item_in_hand.item)
	$item_hand.texture = item_in_hand.item.texture

func _on_ingredient_a_pressed() -> void:
	pass # Replace with function body.


func _on_ingredient_b_pressed() -> void:
	pass # Replace with function body.


func _on_booster_pressed() -> void:
	pass # Replace with function body.


func _on_multiplier_pressed() -> void:
	pass # Replace with function body.


func _on_out_a_pressed() -> void:
	pass # Replace with function body.


func _on_out_b_pressed() -> void:
	pass # Replace with function body.


func _on_out_c_pressed() -> void:
	pass # Replace with function body.
