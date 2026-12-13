extends Panel

@onready var item_visual: TextureRect= $ItemDisplay
@onready var amount_text: Label = $Label
@onready var info_text: RichTextLabel = get_tree().current_scene.get_node("global/info_text")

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

func _on_button_mouse_entered() -> void:
	if current.item:
		info_text.text = current.item.info_text
		if current.item.category == 4:
			info_text.text += str(current.item.strength)
		info_text.reset_size()
		info_text.visible = true
	get_tree().current_scene.get_node("global/AudioStreamPlayer").playing = true

func _on_button_mouse_exited() -> void:
	info_text.visible = false
