extends Node
@onready var left: Button = $left
@onready var right: Button = $right
@onready var light_attack: Button = $light_attack
@onready var heavy_attack: Button = $heavy_attack
@onready var block: Button = $block

func _ready() -> void:
	left.button_down.connect(Input.action_press.bind("laufe_links"))
	left.button_up.connect(Input.action_release.bind("laufe_links"))
	right.button_down.connect(Input.action_press.bind("laufe_rechts"))
	right.button_up.connect(Input.action_release.bind("laufe_rechts"))
	light_attack.button_down.connect(Input.action_press.bind("light_attack"))
	light_attack.button_up.connect(Input.action_release.bind("light_attack"))
	heavy_attack.button_down.connect(Input.action_press.bind("heavy_attack"))
	heavy_attack.button_up.connect(Input.action_release.bind("heavy_attack"))
	block.button_down.connect(Input.action_press.bind("block"))
	block.button_up.connect(Input.action_release.bind("block"))
	if GameManager.mobile_support:
		_on_check_button_toggled(true)
		$CheckButton.button_pressed = true


func _on_check_button_toggled(toggled_on: bool) -> void:
	GameManager.mobile_support = toggled_on
	left.visible = toggled_on
	right.visible = toggled_on
	light_attack.visible = toggled_on
	heavy_attack.visible = toggled_on
	block.visible = toggled_on
