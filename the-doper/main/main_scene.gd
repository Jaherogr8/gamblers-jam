extends Node
@onready var container: Node = $Container
@export var home: PackedScene
var current: Node
var arena: String = "res://locations/arena_new/arena.tscn"
@onready var menu_music: AudioStreamPlayer = $global/menu_music
@onready var tutorial_dialogue: Control = $tutorial_dialogue

func _ready() -> void:
	change_scene("res://locations/home/home_screen.tscn")
	$global/menu_music.play()
	
func change_scene(path: String) -> void:
	tutorial_dialogue.next(path)
	if path == arena:
		$global/menu_music.stop()
	else:
		if !menu_music.playing:
			$global/menu_music.play()
	if current:
		$Container.remove_child(current)
		current.queue_free()
	current = load(path).instantiate()
	$Container.add_child(current)

func hover():
	$global/AudioStreamPlayer.play()
