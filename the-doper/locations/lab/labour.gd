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

@onready var info_text: RichTextLabel = get_tree().current_scene.get_node("global/info_text")
@onready var slots: Array = $brewing_stand.get_children()
@onready var brew_sound: AudioStreamPlayer = $brew_sound

var white_powder: InvItem = preload("res://locations/black_market/inventory/items/White Powder.tres")
var leaf: InvItem = preload("res://locations/black_market/inventory/items/Blue Leaf.tres")
var chem: InvItem = preload("res://locations/black_market/inventory/items/Di-Hydrogen-2,2,3-carbonoxide.tres")
var plutonium: InvItem = preload("res://locations/black_market/inventory/items/Plutonium.tres")

var speed: InvItem = preload("res://locations/black_market/inventory/dopings/speed.tres")
var strength: InvItem = preload("res://locations/black_market/inventory/dopings/strength.tres")
var resistance: InvItem = preload("res://locations/black_market/inventory/dopings/resistance.tres")
var cooldown: InvItem = preload("res://locations/black_market/inventory/dopings/cooldown.tres")
var block_percentage: InvItem = preload("res://locations/black_market/inventory/dopings/block_percentage.tres")
var strong_hit_chance: InvItem = preload("res://locations/black_market/inventory/dopings/strong_hit_percentage.tres")

func _ready() -> void:
	for slot in slots:
		slot.mouse_entered.connect(_on_mouse_entered.bind(slot))
		slot.mouse_exited.connect(_on_mouse_exited)

func _on_brew_pressed() -> void:
	var outputs: Array = [out_a, out_b, out_c].filter(func(res): return res != null)
	var inputs: Array = [ingredient_a, ingredient_b]#
	var output: InvItem
	var power = booster.strength if booster else 1
	
	if !ingredient_a or !ingredient_b or outputs.is_empty() or ingredient_a == ingredient_b:
		$Label.visible = true
		await get_tree().create_timer(1).timeout
		$Label.visible = false
		return
	elif GameManager.tutorial:
		GameManager.tutorial_brewed = true
	
	if inputs.has(white_powder) and inputs.has(leaf):
		output = speed
	elif inputs.has(plutonium) and inputs.has(chem):
		output = strength
	elif inputs.has(white_powder) and inputs.has(chem):
		output = resistance
	elif inputs.has(leaf) and inputs.has(plutonium):
		output = cooldown
	elif inputs.has(leaf) and inputs.has(chem):
		output = block_percentage
	elif inputs.has(white_powder) and inputs.has(plutonium):
		output = strong_hit_chance
	else:
		return

	var result: InvItem
	var exists: InvItem = dopings.contains(output.name, power)
	result = exists if exists and exists.strength == power else output.duplicate()
	result.strength = booster.strength if booster else 1
	var i = multiplier.strength if multiplier else 1
	if outputs.size() < i:
		i = outputs.size()
		
	if i > 0 and out_a:
		out_a = result
		$brewing_stand/Out_a/TextureRect.texture = output.texture
		i -= 1
	if i > 0 and out_b:
		out_b = result
		$brewing_stand/Out_b/TextureRect.texture = output.texture
		i -= 1
	if i > 0 and out_c:
		out_c = result
		$brewing_stand/Out_c/TextureRect.texture = output.texture
		i -= 1
	brew_sound.play()
	clear_input()
	
func clear_input():
	ingredient_a = null
	$brewing_stand/Ingredient_a/TextureRect.texture = null
	ingredient_b = null
	$brewing_stand/Ingredient_b/TextureRect.texture = null
	booster = null
	$brewing_stand/Booster/TextureRect.texture = null
	multiplier = null
	$brewing_stand/Multiplier/TextureRect.texture = null

func _on_inventory_ui_clicked_on_ingredient(inv_slot: InvSlot, inv: Inv) -> void:
	var temp = item_in_hand
	if item_in_hand and (inv == inventory and item_in_hand.category == 4 or inv == dopings and item_in_hand.category != 4) :
		return
	if inv_slot.item and item_in_hand != inv_slot.item:
		$item_hand.texture = inv_slot.item.texture
		item_in_hand = inv_slot.item
		inv.remove(inv_slot.item)
	else:
		item_in_hand = null
		$item_hand.texture = null
	if temp:
		inv.insert(temp)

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
	if GameManager.tutorial and !GameManager.tutorial_brewed:
		return
	inventory.insert(ingredient_a)
	inventory.insert(ingredient_b)
	inventory.insert(booster)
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
		if item_in_hand.category != 4:
			inventory.insert(item_in_hand)
		else:
			dopings.insert(item_in_hand)
	get_tree().current_scene.click()
	get_tree().current_scene.change_scene("res://locations/home/home_screen.tscn")
	
func _on_mouse_entered(node: Node):
	
	var current: InvItem
	
	if node == $brewing_stand/Ingredient_a:
		current = ingredient_a
	elif node == $brewing_stand/Ingredient_b:
		current = ingredient_b
	elif node == $brewing_stand/Booster:
		current = booster
	elif node == $brewing_stand/Multiplier:
		current = multiplier
	elif node == $brewing_stand/Out_a:
		current = out_a
	elif node == $brewing_stand/Out_b:
		current = out_b
	elif node == $brewing_stand/Out_c:
		current = out_c
	
	if current:
		info_text.text = current.info_text
		if current.category == 4:
			info_text.text += str(current.strength)
		info_text.reset_size()
		info_text.visible = true
	
	get_tree().current_scene.hover()

func _on_mouse_exited():
		info_text.visible = false
