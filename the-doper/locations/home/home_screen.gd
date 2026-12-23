extends Control
var item_in_hand: InvItem

var prep_speed: InvItem
var prep_strength: InvItem
var prep_resistance: InvItem
var prep_cooldown: InvItem
var prep_block_percentage: InvItem
var prep_strong_hit_chance: InvItem

@export var dopings: Inv

@onready var info_text: RichTextLabel = get_tree().current_scene.get_node("global/info_text")
@onready var slots: Array = $prep.get_children()

func _ready() -> void:
	for slot in slots:
		slot.mouse_entered.connect(_on_mouse_entered.bind(slot))
		slot.mouse_exited.connect(_on_mouse_exited)
	$CheckButton.button_pressed = GameManager.mobile_support

func _on_inventory_ui_clicked_on_ingredient(inv_slot: InvSlot, inv: Inv) -> void:
	var temp = item_in_hand
	if inv_slot.item and item_in_hand != inv_slot.item:
		$item_hand.texture = inv_slot.item.texture
		item_in_hand = inv_slot.item
		inv.remove(inv_slot.item)
	else:
		item_in_hand = null
		$item_hand.texture = null
	if temp:
		inv.insert(temp)

func _on_prep_speed_pressed() -> void:
	if !item_in_hand or item_in_hand and item_in_hand.name == "speed":
		var temp = item_in_hand
		item_in_hand = prep_speed
		prep_speed = temp
		
		if prep_speed:
			$prep/prep_speed/TextureRect.texture = prep_speed.texture
		else:
			$prep/prep_speed/TextureRect.texture = null
		
		if item_in_hand:
			$item_hand.texture = item_in_hand.texture
		else:
			$item_hand.texture = null

func _on_prep_strength_pressed() -> void:
	if !item_in_hand or item_in_hand and item_in_hand.name == "strength":
		var temp = item_in_hand
		item_in_hand = prep_strength
		prep_strength = temp
		
		if prep_strength:
			$prep/prep_strength/TextureRect.texture = prep_strength.texture
		else:
			$prep/prep_strength/TextureRect.texture = null
		
		if item_in_hand:
			$item_hand.texture = item_in_hand.texture
		else:
			$item_hand.texture = null
		GameManager.tutorial_ready = prep_strength != null

func _on_prep_resistance_pressed() -> void:
	if !item_in_hand or item_in_hand and item_in_hand.name == "resistance":
		var temp = item_in_hand
		item_in_hand = prep_resistance
		prep_resistance = temp
		
		if prep_resistance:
			$prep/prep_resistance/TextureRect.texture = prep_resistance.texture
		else:
			$prep/prep_resistance/TextureRect.texture = null
		
		if item_in_hand:
			$item_hand.texture = item_in_hand.texture
		else:
			$item_hand.texture = null

func _on_prep_cooldown_pressed() -> void:
	if !item_in_hand or item_in_hand and item_in_hand.name == "cooldown":
		var temp = item_in_hand
		item_in_hand = prep_cooldown
		prep_cooldown = temp
		
		if prep_cooldown:
			$prep/prep_cooldown/TextureRect.texture = prep_cooldown.texture
		else:
			$prep/prep_cooldown/TextureRect.texture = null
		
		if item_in_hand:
			$item_hand.texture = item_in_hand.texture
		else:
			$item_hand.texture = null

func _on_prep_block_percentage_pressed() -> void:
	if !item_in_hand or item_in_hand and item_in_hand.name == "block_percentage":
		var temp = item_in_hand
		item_in_hand = prep_block_percentage
		prep_block_percentage = temp
		
		if prep_block_percentage:
			$prep/prep_block_percentage/TextureRect.texture = prep_block_percentage.texture
		else:
			$prep/prep_block_percentage/TextureRect.texture = null
		
		if item_in_hand:
			$item_hand.texture = item_in_hand.texture
		else:
			$item_hand.texture = null
			
func _on_prep_strong_hit_chance_pressed() -> void:
	if !item_in_hand or item_in_hand and item_in_hand.name == "strong_hit_percentage":
		var temp = item_in_hand
		item_in_hand = prep_strong_hit_chance
		prep_strong_hit_chance = temp
		
		if prep_strong_hit_chance:
			$prep/prep_strong_hit_chance/TextureRect.texture = prep_strong_hit_chance.texture
		else:
			$prep/prep_strong_hit_chance/TextureRect.texture = null
		
		if item_in_hand:
			$item_hand.texture = item_in_hand.texture
		else:
			$item_hand.texture = null

func _on_menu_entered(location: String) -> void:
	if GameManager.tutorial:
		get_tree().current_scene.change_scene(location)
		return
	if location != "res://locations/arena_new/arena.tscn":
		GameManager.tutorial_ready = false
		dopings.insert(prep_block_percentage)
		dopings.insert(prep_cooldown)
		dopings.insert(prep_resistance)
		dopings.insert(prep_speed)
		dopings.insert(prep_strength)
		dopings.insert(prep_strong_hit_chance)
	else:
		GameManager.speed = prep_speed.strength if prep_speed else 0
		GameManager.strength = prep_strength.strength if prep_strength else 0
		GameManager.resistance = prep_resistance.strength if prep_resistance else 0
		GameManager.cooldown = prep_cooldown.strength if prep_cooldown else 0
		GameManager.block_percentage = prep_block_percentage.strength if prep_block_percentage else 0
		GameManager.strong_hit_percentage = prep_strong_hit_chance.strength if prep_strong_hit_chance else 0
	dopings.insert(item_in_hand)
	get_tree().current_scene.click()
	get_tree().current_scene.change_scene(location)
	
func _on_mouse_entered(node: Node):
	var current: InvItem
	if node == $prep/prep_block_percentage:
		current = prep_block_percentage
	elif node == $prep/prep_cooldown:
		current = prep_cooldown
	elif node == $prep/prep_resistance:
		current = prep_resistance
	elif node == $prep/prep_speed:
		current = prep_speed
	elif node == $prep/prep_strength:
		current = prep_strength
	elif node == $prep/prep_strong_hit_chance:
		current = prep_strong_hit_chance
	
	if current:
		info_text.text = current.info_text
		if current.category == 4:
			info_text.text += str(current.strength)
		info_text.reset_size()
		info_text.visible = true
	
	get_tree().current_scene.hover()

func _on_mouse_exited():
	info_text.visible = false

func _on_button_pressed() -> void:
	get_tree().current_scene.click()
	await get_tree().create_timer(0.1).timeout
	get_tree().quit()

func _on_this_mouse_entered() -> void:
	get_tree().current_scene.hover()

func _on_check_button_toggled(toggled_on: bool) -> void:
	GameManager.mobile_support = toggled_on
	get_tree().current_scene.click()
