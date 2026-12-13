extends Resource

class_name Inv

signal update
@export var slots: Array[InvSlot]

# inventory resource

func insert(item: InvItem):
	if !item:
		return
	
	var itemslots: Array = slots.filter(func(slot): return slot.item == item)
	
	if !itemslots.is_empty():
		itemslots[0].amount += 1

	else:
		var emptyslots: Array = slots.filter(func(slot): return slot.item== null)

		if !emptyslots.is_empty():
			emptyslots[0].item= item
			emptyslots[0].amount=1

	update.emit()

func remove(item: InvItem):
	var itemslots: = slots.filter(func(slot): return slot.item == item)
	var itemslot: InvSlot
	
	if !itemslots.is_empty():
		itemslot = itemslots[0]
		itemslot.amount -= 1
		if itemslot.amount <= 0:
			itemslot.item = null
		update.emit()

func contains(name: String, strength: int):
	for i in slots:
		if i.item and i.item.name == name and i.item.strength == strength:
			return i.item
