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

func _on_inventory_ui_clicked_on_ingredient(inv_slot: InvSlot) -> void:
	var temp = item_in_hand
	if inv_slot.item:
		$item_hand.texture = inv_slot.item.texture
		item_in_hand = inv_slot.item
		inventory.remove(inv_slot.item)
	else:
		item_in_hand = null
		$item_hand.texture = null
	if temp:
		inventory.insert(temp)



func _on_ingredient_a_pressed() -> void:
	if item_in_hand == null or item_in_hand.cathegory == 1:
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
	if item_in_hand == null or item_in_hand.cathegory == 1:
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
	if item_in_hand == null or item_in_hand.cathegory == 3:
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
	if item_in_hand == null or item_in_hand.cathegory == 2:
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
	if item_in_hand == null or item_in_hand.cathegory == 0:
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
	if item_in_hand == null or item_in_hand.cathegory == 0:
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
	if item_in_hand == null or item_in_hand.cathegory == 0:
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
