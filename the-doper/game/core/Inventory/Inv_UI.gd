extends Control

@onready var inv: Inv = preload("res://game/core/Inventory/player_inventory.tres")
@onready var slots: Array = $Inv_bg/GridContainer.get_children()
var is_open: bool= false

func _ready():
	open()
	update_slots()
	
	
func update_slots():
	for i in range(min(inv.item.size(), slots.size())):
		slots[i].update(inv.item[i])


func open():
	visible = true
	is_open = true

func close():
	visible = false
	is_open = false
	
#open close skript
