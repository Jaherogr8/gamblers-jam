extends Node
@onready var container: Node = $Container
@export var home: PackedScene
var current: Node
var arena: String = "res://locations/arena_new/arena.tscn"

func _ready() -> void:
	change_scene("res://locations/home/home_screen.tscn")
	$global/menu_music.play()
	
func change_scene(path: String) -> void:
	if path == arena:
		stop_music()
	else:
		menu_music()
	if current:
		$Container.remove_child(current)
		current.queue_free()
	current = load(path).instantiate()
	$Container.add_child(current)

func hover():
	$global/AudioStreamPlayer.play()

func stop_music():
	$global/menu_music.stop()
	$global/fight_music.stop()

func fight_music():
	$global/fight_music.play()

func menu_music():
	if $global/menu_music.playing == false:
		$global/fight_music.stop()
		$global/menu_music.play()
