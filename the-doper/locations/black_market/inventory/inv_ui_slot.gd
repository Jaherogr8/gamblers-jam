extends Panel

@onready var item_visual: TextureRect= $ItemDisplay
@onready var amount_text: Label = $Label

var current: InvSlot

signal slot_pressed(InvSlot)

func update(slot: InvSlot):
	current = slot
	if !slot.item:
		item_visual.visible= false
		amount_text.visible=false
	else:
		item_visual.visible = true
		item_visual.texture = slot.item.texture
		amount_text.visible=true
		amount_text.text = str(slot.amount)



func _on_button_pressed() -> void:
		slot_pressed.emit(current)


func _on_texture_rect_mouse_entered() -> void:
	pass

func _on_texture_rect_mouse_exited() -> void:
	pass
