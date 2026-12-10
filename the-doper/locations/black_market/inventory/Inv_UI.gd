extends Control

@onready var inv: Inv = preload("res://locations/black_market/inventory/player_inventory.tres")
@onready var slots: Array = $Inv_bg/GridContainer.get_children()
var is_open: bool= false
signal clicked_on_ingredient(inv_slot: InvSlot)

func _ready():
	inv.update.connect(update_slots)
	open()
	update_slots()
	
	for slot in $Inv_bg/GridContainer.get_children():
		slot.slot_pressed.connect(_on_slot_pressed)

func update_slots():
	for i in range(min(inv.slots.size(), slots.size())):
		slots[i].update(inv.slots[i])


func open():
	visible = true
	is_open = true

func close():
	visible = false
	is_open = false
	
func _on_slot_pressed(inv_slot: InvSlot):
	clicked_on_ingredient.emit(inv_slot)
