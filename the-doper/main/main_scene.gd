extends Node
@onready var container: Node = $Container
@export var home: PackedScene


func _ready() -> void:
	container.add_child(home.instantiate())
