extends Node
@onready var container: Node = $Container
@export var home: PackedScene
var current: PackedScene

func _ready() -> void:
	container.add_child(home.instantiate())
	current = home
