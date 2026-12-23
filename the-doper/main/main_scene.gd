extends Node
@onready var container: Node = $Container
@export var home: PackedScene
var current: Node
var arena: String = "res://locations/arena_new/arena.tscn"
@onready var menu_music: AudioStreamPlayer = $global/menu_music
@onready var tutorial_dialogue: Control = $tutorial_dialogue
@onready var click_sound: AudioStreamPlayer = $global/click
@onready var hover_sound: AudioStreamPlayer = $global/hover

func _ready() -> void:
	change_scene("res://locations/home/home_screen.tscn")
	$global/menu_music.play()

func change_scene(path: String) -> void:
	if GameManager.tutorial:
		if path == "res://locations/home/home_screen.tscn":
			if GameManager.tutorial_step == 0:
				tutorial_dialogue.next(0)
			elif GameManager.tutorial_step == 1:
				if false in GameManager.tutorial_bought:
					return
			elif GameManager.tutorial_step == 2:
				if !GameManager.tutorial_brewed:
					return
				tutorial_dialogue.next(3)
		elif path == "res://locations/black_market/blackmarket.tscn" and GameManager.tutorial_step == 0:
			GameManager.tutorial_step = 1
			tutorial_dialogue.next(1)
		elif path == "res://locations/lab/labour.tscn" and GameManager.tutorial_step == 1:
			GameManager.tutorial_step = 2
			tutorial_dialogue.next(2)
		elif path == arena and GameManager.tutorial_ready:
			pass
		else:
			return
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
	hover_sound.play()

func click():
	click_sound.play()
