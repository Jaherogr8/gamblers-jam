extends Control

@onready var inv: Inv = preload("res://locations/black_market/inventory/player_inventory.tres")
@onready var slots: Array = $Inv_bg/GridContainer.get_children()
var is_open: bool= false

func _ready():
	inv.update.connect(update_slots)
	open()
	update_slots()
	
	
func update_slots():
	for i in range(min(inv.slots.size(), slots.size())):
		slots[i].update(inv.slots[i])


func open():
	visible = true
	is_open = true

func close():
	visible = false
	is_open = false
	
#open close skript
