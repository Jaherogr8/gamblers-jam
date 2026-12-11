extends Control
var item_in_hand: InvItem

var ingredient_a: InvItem
var ingredient_b: InvItem
var booster: InvItem
var multiplier: InvItem
var out_a: InvItem
var out_b: InvItem
var out_c: InvItem

@export var inventory: Inv
@export var dopings: Inv

func _on_inventory_ui_clicked_on_ingredient(inv_slot: InvSlot) -> void:
	var temp = item_in_hand
	if inv_slot.item and inv_slot.item:
		$item_hand.texture = inv_slot.item.texture
		item_in_hand = inv_slot.item
		inventory.remove(inv_slot.item)
	else:
		item_in_hand = null
		$item_hand.texture = null
	if temp:
		inventory.insert(temp)



func _on_ingredient_a_pressed() -> void:
	if item_in_hand == null or item_in_hand.category == 1:
		var temp = item_in_hand
		item_in_hand = ingredient_a
		ingredient_a = temp
		
		if ingredient_a:
			$brewing_stand/Ingredient_a/TextureRect.texture = ingredient_a.texture
		else:
			$brewing_stand/Ingredient_a/TextureRect.texture = null
		
		if item_in_hand:
			$item_hand.texture = item_in_hand.texture
		else:
			$item_hand.texture = null

func _on_ingredient_b_pressed() -> void:
	if item_in_hand == null or item_in_hand.category == 1:
		var temp = item_in_hand
		item_in_hand = ingredient_b
		ingredient_b = temp
		
		if ingredient_b:
			$brewing_stand/Ingredient_b/TextureRect.texture = ingredient_b.texture
		else:
			$brewing_stand/Ingredient_b/TextureRect.texture = null
		
		if item_in_hand:
			$item_hand.texture = item_in_hand.texture
		else:
			$item_hand.texture = null

func _on_booster_pressed() -> void:
	if item_in_hand == null or item_in_hand.category == 3:
		var temp = item_in_hand
		item_in_hand = booster
		booster = temp
		
		if booster:
			$brewing_stand/Booster/TextureRect.texture = booster.texture
		else:
			$brewing_stand/Booster/TextureRect.texture = null
		
		if item_in_hand:
			$item_hand.texture = item_in_hand.texture
		else:
			$item_hand.texture = null

func _on_multiplier_pressed() -> void:
	if item_in_hand == null or item_in_hand.category == 2:
		var temp = item_in_hand
		item_in_hand = multiplier
		multiplier = temp
		
		if multiplier:
			$brewing_stand/Multiplier/TextureRect.texture = multiplier.texture
		else:
			$brewing_stand/Multiplier/TextureRect.texture = null
		
		if item_in_hand:
			$item_hand.texture = item_in_hand.texture
		else:
			$item_hand.texture = null

func _on_out_a_pressed() -> void:
	if item_in_hand == null or item_in_hand.category == 0:
		var temp = item_in_hand
		item_in_hand = out_a
		out_a = temp
		
		if out_a:
			$brewing_stand/Out_a/TextureRect.texture = out_a.texture
		else:
			$brewing_stand/Out_a/TextureRect.texture = null
		
		if item_in_hand:
			$item_hand.texture = item_in_hand.texture
		else:
			$item_hand.texture = null

func _on_out_b_pressed() -> void:
	if item_in_hand == null or item_in_hand.category == 0:
		var temp = item_in_hand
		item_in_hand = out_b
		out_b = temp
		
		if out_b:
			$brewing_stand/Out_b/TextureRect.texture = out_b.texture
		else:
			$brewing_stand/Out_b/TextureRect.texture = null
		
		if item_in_hand:
			$item_hand.texture = item_in_hand.texture
		else:
			$item_hand.texture = null

func _on_out_c_pressed() -> void:
	if item_in_hand == null or item_in_hand.category == 0:
		var temp = item_in_hand
		item_in_hand = out_c
		out_c = temp
		
		if out_c:
			$brewing_stand/Out_c/TextureRect.texture = out_c.texture
		else:
			$brewing_stand/Out_c/TextureRect.texture = null
		
		if item_in_hand:
			$item_hand.texture = item_in_hand.texture
		else:
			$item_hand.texture = null


func _on_back_button_pressed() -> void:
	if ingredient_a:
		inventory.insert(ingredient_a)
	if ingredient_b:
		inventory.insert(ingredient_b)
	if booster:
		inventory.insert(booster)
	if multiplier:
		inventory.insert(multiplier)
	if out_a:
		if out_a.category != 4:
			inventory.insert(out_a)
		else:
			dopings.insert(out_a)
	if out_b:
		if out_b.category != 4:
			inventory.insert(out_b)
		else:
			dopings.insert(out_b)
	if out_c:
		if out_c.category != 4:
			inventory.insert(out_c)
		else:
			dopings.insert(out_c)
	if item_in_hand:
		if out_c.category != 4:
			inventory.insert(item_in_hand)
		else:
			dopings.insert(item_in_hand)
	get_tree().current_scene.change_scene("res://locations/home/home_screen.tscn")
