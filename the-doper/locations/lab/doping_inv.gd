extends Control

@onready var inv: Inv = preload("res://locations/black_market/inventory/dopings.tres")
@onready var slots: Array = $ScrollContainer/HBoxContainer.get_children()
signal clicked_on_ingredient(inv_slot: InvSlot)

func _ready():
	inv.update.connect(update_slots)
	update_slots()
	
	for slot in slots:
		slot.slot_pressed.connect(_on_slot_pressed)

func update_slots():
	for i in range(min(inv.slots.size(), slots.size())):
		slots[i].update(inv.slots[i])

func _on_slot_pressed(inv_slot: InvSlot):
	clicked_on_ingredient.emit(inv_slot, inv)
