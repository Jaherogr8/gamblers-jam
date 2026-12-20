extends Control

@onready var label: RichTextLabel = $Label

var dialogue_progress: int = 0
var dialogue_list: Array[String] = [
	"",
	"",
	"",
	"",
]

func next(part: String):
	if part == "res://locations/home/home_screen.tscn" and dialogue_progress == 0:
		#visible = true
		pass
