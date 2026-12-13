extends Node
@onready var container: Node = $Container
@export var home: PackedScene
var current: Node

func _ready() -> void:
	change_scene("res://locations/home/home_screen.tscn")
	
func change_scene(path: String) -> void:
	if current:
		$Container.remove_child(current)
		current.queue_free()
	current = load(path).instantiate()
	$Container.add_child(current)

func hover():
	$global/AudioStreamPlayer.playing = true
